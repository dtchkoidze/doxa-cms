<?php

namespace Doxa\Mcp\Http\Controllers;

use Doxa\Mcp\Libraries\AuthorizationCodes;
use Doxa\Mcp\Libraries\AuthorizationRequest;
use Doxa\Mcp\Libraries\McpHost;
use Doxa\Mcp\Libraries\McpUsers;
use Doxa\Mcp\Libraries\OAuthClients;
use Doxa\User\Libraries\Registration as REG;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

/**
 * OAuth MCP: для гостя — универсальный intro (словарь продукта), затем логин/регистрация;
 * для вошедшего — «Разрешить» / «Отклонить».
 */
class AuthorizeController
{
    public function __construct(
        private readonly OAuthClients $clients,
        private readonly AuthorizationCodes $codes,
        private readonly McpUsers $users,
        private readonly McpHost $host,
    ) {}

    /**
     * Показывает intro гостю или страницу подтверждения вошедшему; плохой запрос — ошибка клиенту или страница ошибки.
     */
    public function show(): View|RedirectResponse
    {
        $authRequest = new AuthorizationRequest(request()->query(), $this->clients, $this->host);
        if (!$authRequest->isValid()) {
            return $this->rejected($authRequest);
        }

        $returnPath = request()->getRequestUri();

        if (!Auth::check()) {
            return $this->intro($returnPath);
        }

        $user = Auth::user();
        if (!$this->users->isActive($user)) {
            return redirect()->away($authRequest->redirectUrl(['error' => 'access_denied']));
        }

        REG::init();

        return view('doxa-mcp::authorize', [
            'wrapper' => REG::authWrapper(),
            'title' => vocab('mcp_consent_title'),
            'clientName' => $authRequest->client->client_name ?? $authRequest->client->client_id,
            'userName' => $this->userLabel($user),
            'switchAccountUrl' => route('auth.logout') . '?return=' . rawurlencode($this->loginUrl($returnPath)),
            'params' => $authRequest->formParams(),
        ]);
    }

    /**
     * Возвращает гостевой экран перед входом: тексты из словаря продукта, кнопки входа и регистрации с возвратом на OAuth.
     */
    private function intro(string $returnPath): View
    {
        REG::init();

        $intro = config('doxa_mcp.intro', []);
        $titleKey = is_string($intro['title'] ?? null) ? $intro['title'] : 'mcp_intro_title';
        $loginKey = is_string($intro['login'] ?? null) ? $intro['login'] : 'mcp_intro_login';
        $registerKey = is_string($intro['register'] ?? null) ? $intro['register'] : 'mcp_intro_register';
        $bodyKey = $this->introBodyKey($intro);

        return view('doxa-mcp::intro', [
            'wrapper' => REG::authWrapper(),
            'title' => vocab($titleKey),
            'body' => textblock($bodyKey),
            'loginLabel' => vocab($loginKey),
            'registerLabel' => vocab($registerKey),
            'loginUrl' => $this->loginUrl($returnPath),
            'registerUrl' => $this->registerUrl($returnPath),
        ]);
    }

    /**
     * Возвращает ключ text_block для тела intro: из body_by_mcp по ключу MCP или общий body.
     *
     * @param array<string, mixed> $intro
     */
    private function introBodyKey(array $intro): string
    {
        $byMcp = $intro['body_by_mcp'] ?? null;
        $mcpKey = $this->host->mcpKey();
        if (is_array($byMcp) && is_string($mcpKey) && isset($byMcp[$mcpKey]) && is_string($byMcp[$mcpKey]) && $byMcp[$mcpKey] !== '') {
            return $byMcp[$mcpKey];
        }

        return is_string($intro['body'] ?? null) && $intro['body'] !== ''
            ? $intro['body']
            : 'mcp_intro_body';
    }

    /**
     * Принимает решение пользователя: «Разрешить» — код авторизации клиенту, иначе — access_denied.
     */
    public function decide(): RedirectResponse|View
    {
        $authRequest = new AuthorizationRequest(request()->all(), $this->clients, $this->host);
        if (!$authRequest->isValid()) {
            return $this->rejected($authRequest);
        }

        if (!Auth::check()) {
            // Снова intro, а не сразу login — единый гостевой вход в OAuth.
            return redirect()->to('/oauth/authorize?' . http_build_query($authRequest->formParams(), '', '&', PHP_QUERY_RFC3986));
        }

        if (request('decision') !== 'allow' || !$this->users->isActive(Auth::user())) {
            return redirect()->away($authRequest->redirectUrl(['error' => 'access_denied']));
        }

        $code = $this->codes->issue($authRequest, (int) Auth::id(), $this->host->context());

        return redirect()->away($authRequest->redirectUrl(['code' => $code]));
    }

    /**
     * Возвращает ошибку запроса: редиректом клиенту, если redirect_uri проверен, иначе страницей ошибки.
     */
    private function rejected(AuthorizationRequest $authRequest): RedirectResponse|View
    {
        if ($authRequest->canRedirectError()) {
            return redirect()->away($authRequest->redirectUrl([
                'error' => $authRequest->error,
                'error_description' => $authRequest->errorDescription,
            ]));
        }

        REG::init();

        return view('doxa-mcp::error', [
            'wrapper' => REG::authWrapper(),
            'title' => vocab('mcp_consent_error_title'),
            'error' => $authRequest->error,
            'errorDescription' => $authRequest->errorDescription,
        ]);
    }

    /**
     * Возвращает адрес входа с возвратом на $returnPath (doxa_mcp.login_url).
     */
    private function loginUrl(string $returnPath): string
    {
        return str_replace('{return}', rawurlencode($returnPath), config('doxa_mcp.login_url'));
    }

    /**
     * Возвращает адрес регистрации с возвратом на $returnPath (doxa_mcp.register_url).
     */
    private function registerUrl(string $returnPath): string
    {
        $template = config('doxa_mcp.register_url', '/auth/register?referer={return}');

        return str_replace('{return}', rawurlencode($returnPath), $template);
    }

    /**
     * Возвращает подпись пользователя для страницы: имя и email, что есть.
     */
    private function userLabel(object $user): string
    {
        $parts = array_filter([trim((string) $user->name), trim((string) $user->email)], fn (string $part) => $part !== '');

        return implode(' · ', $parts);
    }
}
