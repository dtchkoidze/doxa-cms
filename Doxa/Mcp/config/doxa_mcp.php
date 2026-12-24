<?php

/**
 * MCP-сервер для ChatGPT и других MCP-клиентов: OAuth 2.1 (PKCE, refresh, регистрация клиента),
 * адреса /mcp/{ключ}, журнал вызовов.
 * Проект включает модуль и задаёт серверы своим config/doxa_mcp.php.
 * Продукт хоста — Registration::authSessionContext(), как у user_auth_sessions; токен действует только на своём продукте.
 * Таблицы — Doxa/Mcp/docs/sql/mcp.sql (вручную, migrate не используется).
 */
return [
    /** Модуль выключен, пока проект не включит его. */
    'enabled' => false,

    /**
     * Код продукта хоста => [ключ пути MCP => класс сервера (наследник Laravel\Mcp\Server)].
     * Пример: 'servicer' => ['servicer' => ServicerMcpServer::class, 'scheduler' => SchedulerMcpServer::class].
     * Хост без записи — 404 на /mcp/{ключ}, OAuth и служебных адресах. Голого /mcp нет.
     */
    'servers' => [],

    /**
     * Middleware OAuth API и /mcp/{ключ} до проверки токена: маршруты вне группы web (без сессии и CSRF),
     * сюда проект кладёт то, что поднимает продукт хоста.
     */
    'middleware' => [],

    /** Префикс MCP-серверов от корня хоста; полный путь — /{path}/{ключ}. */
    'path' => 'mcp',

    /** Страница входа; {return} — адрес страницы подтверждения доступа (rawurlencode). */
    'login_url' => '/auth/login?referer={return}',

    /** Страница регистрации; {return} — как у login_url. */
    'register_url' => '/auth/register?referer={return}',

    /**
     * Гостевой экран перед входом в OAuth (Connect). Тексты — в словаре продукта/канала.
     * title/login/register — ключи vocabulary; body — ключ text_block (без префикса txt.).
     * body_by_mcp — необязательно: ключ пути MCP => другой text_block (несколько серверов на одном хосте).
     */
    'intro' => [
        'title' => 'mcp_intro_title',
        'login' => 'mcp_intro_login',
        'register' => 'mcp_intro_register',
        'body' => 'mcp_intro_body',
        'body_by_mcp' => [
            // 'servicer' => 'mcp_intro_body_servicer',
        ],
    ],

    /** Разрешённые redirect_uri при регистрации клиента (regex). */
    'redirect_uri_patterns' => [
        '#^https://chatgpt\.com/connector/oauth/[A-Za-z0-9_-]+$#',
        '#^https://chatgpt\.com/connector_platform_oauth_redirect$#',
        // Claude: claude.ai, Desktop, mobile, Cowork
        '#^https://claude\.ai/api/mcp/auth_callback$#',
        // Gemini (Google Connected Apps): oauth-redirect[-sandbox|-test].googleusercontent.com/r/* и /a/*
        '#^https://oauth-redirect(-sandbox|-test)?\.googleusercontent\.com/[ra]/[A-Za-z0-9._-]+$#',
    ],

    /** Единственный scope токена. */
    'scope' => 'mcp',

    /**
     * Имена MCP-tools, которые можно вызвать через tools/call без access-токена (mixed auth).
     * Остальные tools/call без Bearer: ChatGPT — HTTP 200 mixed auth, Claude — HTTP 401. Проект задаёт список в своём config/doxa_mcp.php.
     */
    'public_tools' => [],

    'code_ttl_minutes' => 5,

    'access_ttl_minutes' => 60,

    'refresh_ttl_days' => 30,

    /** Запросов к /mcp в минуту на один токен. */
    'rate_per_minute' => 60,
];
