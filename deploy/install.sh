#!/bin/bash
# Выкладка оболочки molokohub на сервер. Запускать на Mac из корня репозитория: bash deploy/install.sh
# Кладёт public/ в /opt/molokohub, заменяет блок molokohub.site в Caddy (с бэкапом и откатом при ошибке конфига).
# Бэкап /etc/caddy/Caddyfile.bak.molokohub создаётся один раз (исходное состояние) и служит основой при повторных запусках.
set -euo pipefail
cd "$(dirname "$0")/.."
tar -c public deploy | ssh -i ~/.ssh/aeza_pool -o BatchMode=yes root@193.41.86.92 '
set -e
mkdir -p /opt/molokohub /root/molokohub-src
tar -x -C /root/molokohub-src
rm -rf /opt/molokohub/public
cp -r /root/molokohub-src/public /opt/molokohub/
chmod -R a+rX /opt/molokohub
B=/etc/caddy/Caddyfile
[ -f $B.bak.molokohub ] || cp $B $B.bak.molokohub
cp $B /root/Caddyfile.before-install
python3 - <<EOF
import re
s = open("$B.bak.molokohub").read()
m = re.search(r"(?m)^molokohub\.site \{", s)
if not m:
    raise SystemExit("в бэкапе нет блока molokohub.site")
new = open("/root/molokohub-src/deploy/Caddyfile.snippet").read()
new = new[re.search(r"(?m)^molokohub\.site \{", new).start():]
# блок molokohub.site последний в файле; всё до него (пул, хаб, droidhub, pool) остаётся как было
open("$B", "w").write(s[:m.start()] + new)
EOF
if caddy validate --config $B --adapter caddyfile >/tmp/cv.txt 2>&1; then
  systemctl reload caddy && sleep 2 && systemctl is-active caddy
else
  tail -3 /tmp/cv.txt; cp /root/Caddyfile.before-install $B; echo ROLLED_BACK; exit 1
fi'
