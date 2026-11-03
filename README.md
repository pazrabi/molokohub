# molokohub

Единый сайт `molokohub.site`: общая шапка «Gemini Pool | DroidHub», вкладки без перезагрузки, один вход.

- `public/` — статическая оболочка (HTML/CSS/JS без сборки). Панели открываются в iframe с `?embed=1`, загружаются при первом открытии и дальше живут в фоне.
- `deploy/Caddyfile.snippet` — шлюз: `/` статика (за `forward_auth` на `/sso/verify`), `/api/pool/*` → 127.0.0.1:8080, `/api/droid/*` → 127.0.0.1:8090, `/sso/*` → DroidHub.

## Фаза 1 (сейчас)
Оболочка с iframe. Нужно от панелей: режим `?embed=1` (скрыть свою шапку/полоску вкладок) и разрешить встраивание тем же сайтом (`Content-Security-Policy: frame-ancestors https://molokohub.site`, без `X-Frame-Options: DENY`).

## Фаза 2 (по желанию)
Нативные модули вместо iframe, запросы через `/api/pool/*` и `/api/droid/*`.
