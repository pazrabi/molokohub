# molokohub — правила для Claude

Третий проект рядом с `~/projects/droidhub` и `~/projects/gemini-pool`: единая оболочка сайта `molokohub.site`.
Владелец — новичок, говорит по-русски; объяснять просто. Роль Claude — тимлид: работу над кодом можно отдавать пулу Gemini (MCP `gemini-pool`), результат принимать самому.

- Каждое действие по проекту записывать в `JOURNAL.md`.
- Без сборщиков и внешних CDN: чистые HTML/CSS/JS.
- Стиль — переменные из панели Gemini Pool (см. `public/style.css`).
- Вход один: cookie `molokohub_sso` (см. `~/projects/droidhub/docs/sso-for-pool.md`). Секреты в репозиторий не класть.
- Не менять `/etc/caddy/Caddyfile` на сервере без явного согласия владельца; не трогать блок `193-41-86-92.sslip.io`.
- Не пушить в `main` общих репозиториев, пока идут задачи пула.
