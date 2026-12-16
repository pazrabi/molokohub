# molokohub

Единая оболочка `molokohub.site` со вкладками Gemini Pool, DroidHub и VPS Pool. Один вход для всех вкладок.

`public/` содержит шапку и переключение вкладок. Каждая панель загружается в iframe при первом открытии. Разметка и код панелей находятся в соседних проектах.

| Вкладка | Проект | Адрес панели |
| --- | --- | --- |
| Gemini Pool | `~/projects/gemini-pool` | `https://pool.molokohub.site/?embed=1` |
| DroidHub | `~/projects/droidhub` | `https://droidhub.molokohub.site/?embed=1` |
| VPS Pool | `~/projects/vps-pool` | `/vps-pool/?embed=1` |

`MOLOKOHUB_SSH_HOST=user@host bash deploy/install.sh` публикует оболочку в `/opt/molokohub/public`. Панели выкладываются из своих проектов. VPS Pool подключает статику по пути `/vps-pool/` при собственной выкладке, а вкладка открывается по `/#servers`.

`deploy/Caddyfile.snippet` описывает шлюз для оболочки, панелей и единого входа. На маршруте `/api/servers/*` Caddy проверяет вход через DroidHub и передаёт запросы VPS Pool на `127.0.0.1:8075`. При развёртывании сайта конфигурация Caddy применяется отдельно с согласия владельца.
