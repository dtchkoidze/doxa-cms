<?php

namespace Doxa\Mcp\Http\Middleware;

use Closure;
use Doxa\Mcp\Libraries\McpHost;
use Doxa\Mcp\Libraries\McpUsers;
use Doxa\Mcp\Libraries\OAuthTokens;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

/**
 * Вход на /mcp/{ключ} по access-токену OAuth: токен действует, выдан для продукта этого хоста, пользователь активен.
 * Пользователь ставится в Auth на время запроса (без сессии); строка токена — в атрибуте запроса TOKEN_ATTRIBUTE.
 * Без токена: initialize / tools/list / ping и tools/call для doxa_mcp.public_tools.
 * tools/call защищённого tool без токена: ChatGPT и неизвестный клиент — HTTP 200 + result.isError
 * и _meta mcp/www_authenticate (так ChatGPT mixed auth показывает OAuth, а не «denied access» на голом HTTP 401).
 * Claude на тот же вызов — HTTP 401 с WWW-Authenticate: вход Claude открывает только по транспортному 401.
 * Прочие методы без токена — 401 с WWW-Authenticate.
 */
class AuthenticateMcpToken
{
    public const TOKEN_ATTRIBUTE = 'doxa_mcp_token';

    /**
     * Методы JSON-RPC, которые можно вызвать без access-токена (discovery и служебные).
     *
     * @var list<string>
     */
    private const PUBLIC_RPC_METHODS = [
        'initialize',
        'notifications/initialized',
        'tools/list',
        'ping',
    ];

    public function __construct(
        private readonly OAuthTokens $tokens,
        private readonly McpUsers $users,
        private readonly McpHost $host,
    ) {}

    /**
     * @param Closure(Request): Response $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $message = $this->jsonRpcMessage($request);
        $plain = $request->bearerToken();

        if ($plain === null || $plain === '') {
            if ($this->isPublicRpcMethod($message)) {
                return $next($request);
            }

            if ($this->isToolsCall($message)) {
                return $this->denyProtectedToolCall($request, $message, 'invalid_token', 'Authorization required to call this tool');
            }

            return $this->unauthorized(null);
        }

        $token = $this->tokens->findActiveByAccessToken($plain);
        if ($token === null || $token->product !== $this->host->context()) {
            if ($this->isToolsCall($message)) {
                return $this->denyProtectedToolCall($request, $message, 'invalid_token', 'Access token is invalid or expired');
            }

            return $this->unauthorized('invalid_token');
        }

        $user = $this->users->findActive((int) $token->user_id);
        if ($user === null) {
            if ($this->isToolsCall($message)) {
                return $this->denyProtectedToolCall($request, $message, 'invalid_token', 'Access token is invalid or expired');
            }

            return $this->unauthorized('invalid_token');
        }

        Auth::setUser($user);
        $this->tokens->markUsed((int) $token->id);
        $request->attributes->set(self::TOKEN_ATTRIBUTE, $token);

        return $next($request);
    }

    /**
     * Возвращает разобранное JSON-RPC тело или null.
     *
     * @return array<string, mixed>|null
     */
    private function jsonRpcMessage(Request $request): ?array
    {
        $message = json_decode((string) $request->getContent(), true);

        return is_array($message) ? $message : null;
    }

    /**
     * Возвращает true, если JSON-RPC без токена разрешён: discovery-методы или tools/call публичного tool.
     *
     * @param array<string, mixed>|null $message
     */
    private function isPublicRpcMethod(?array $message): bool
    {
        if ($message === null || !isset($message['method']) || !is_string($message['method'])) {
            return false;
        }

        if (in_array($message['method'], self::PUBLIC_RPC_METHODS, true)) {
            return true;
        }

        if (!$this->isToolsCall($message)) {
            return false;
        }

        $params = is_array($message['params'] ?? null) ? $message['params'] : [];
        $tool = $params['name'] ?? null;
        if (!is_string($tool) || $tool === '') {
            return false;
        }

        /** @var list<string> $publicTools */
        $publicTools = config('doxa_mcp.public_tools', []);

        return in_array($tool, $publicTools, true);
    }

    /**
     * Возвращает true, если сообщение — tools/call.
     *
     * @param array<string, mixed>|null $message
     */
    private function isToolsCall(?array $message): bool
    {
        return $message !== null
            && isset($message['method'])
            && $message['method'] === 'tools/call';
    }

    /**
     * Отказывает в tools/call защищённого инструмента: Claude получает HTTP 401, ChatGPT и неизвестный клиент — HTTP 200 mixed auth.
     *
     * @param array<string, mixed> $message
     */
    private function denyProtectedToolCall(Request $request, array $message, string $error, string $description): Response
    {
        if ($this->isClaudeClient($request)) {
            return $this->unauthorized($error);
        }

        return $this->unauthorizedToolCall($message, $error, $description);
    }

    /**
     * Возвращает true, если запрос пришёл от Claude: заголовок x-anthropic-client или User-Agent Claude-User / claude-code/.
     */
    private function isClaudeClient(Request $request): bool
    {
        $anthropicClient = $request->headers->get('x-anthropic-client');
        if (is_string($anthropicClient) && $anthropicClient !== '') {
            return true;
        }

        $userAgent = (string) $request->userAgent();

        return str_starts_with($userAgent, 'Claude-User')
            || str_starts_with($userAgent, 'claude-code/');
    }

    /**
     * Возвращает JSON-RPC result с isError и mcp/www_authenticate (OpenAI mixed auth), HTTP 200.
     *
     * @param array<string, mixed> $message
     */
    private function unauthorizedToolCall(array $message, string $error, string $description): Response
    {
        $challenge = $this->wwwAuthenticateChallenge($error, $description);

        return response()->json([
            'jsonrpc' => '2.0',
            'id' => $message['id'] ?? null,
            'result' => [
                'content' => [
                    [
                        'type' => 'text',
                        'text' => 'Authentication required: authorize your App4Pro account to use this tool.',
                    ],
                ],
                'isError' => true,
                '_meta' => [
                    'mcp/www_authenticate' => [$challenge],
                ],
            ],
        ]);
    }

    /**
     * Возвращает 401 с WWW-Authenticate (RFC 9728): адрес документа ресурса и код ошибки, если токен был.
     */
    private function unauthorized(?string $error): Response
    {
        $challenge = $this->wwwAuthenticateChallenge($error, null);

        return response()->json([
            'error' => $error ?? 'unauthorized',
        ], 401, [
            'WWW-Authenticate' => $challenge,
        ]);
    }

    /**
     * Возвращает значение WWW-Authenticate / mcp/www_authenticate для OAuth-вызова клиента.
     */
    private function wwwAuthenticateChallenge(?string $error, ?string $description): string
    {
        $parts = [
            'resource_metadata="' . $this->host->protectedResourceMetadataUrl() . '"',
        ];
        if ($error !== null && $error !== '') {
            $parts[] = 'error="' . $error . '"';
        }
        if ($description !== null && $description !== '') {
            $parts[] = 'error_description="' . str_replace('"', '\\"', $description) . '"';
        }

        return 'Bearer ' . implode(', ', $parts);
    }
}
