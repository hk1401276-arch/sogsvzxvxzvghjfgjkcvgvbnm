#!/usr/bin/env bash
# Age Lavalink chalu hoy, ready hole bot chalu hoy.

# Password na dile protibar random password toiri hobe
export LAVALINK_SERVER_PASSWORD="${LAVALINK_SERVER_PASSWORD:-$(cat /proc/sys/kernel/random/uuid)}"

# Bot same container er Lavalink e connect korbe
export LAVALINK_HOSTS=127.0.0.1
export LAVALINK_PORTS=2333
export LAVALINK_PASSWORDS="$LAVALINK_SERVER_PASSWORD"
export LAVALINK_SECURES=false

echo "[start] Lavalink chalu hocche..."
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
(cd "$APP_DIR/lavalink" && exec java -Xmx"${LAVALINK_MEMORY:-384M}" -jar Lavalink.jar) &
LAVA_PID=$!

trap 'kill $LAVA_PID $BOT_PID 2>/dev/null; exit 0' TERM INT

ready=0
for _ in $(seq 1 90); do
  if curl -fs -H "Authorization: $LAVALINK_SERVER_PASSWORD" http://127.0.0.1:2333/version >/dev/null; then
    ready=1; break
  fi
  kill -0 $LAVA_PID 2>/dev/null || break
  sleep 2
done

if [ "$ready" != "1" ]; then
  echo "[start] Lavalink chalu holo na. Upor er log dekho."
  kill $LAVA_PID 2>/dev/null
  exit 1
fi

echo "[start] Lavalink ready. Bot chalu hocche..."
cd "$APP_DIR" || exit 1
node Groove/index.js &
BOT_PID=$!

# Je kono ekta bondho hole container bondho hobe, Railway restart korbe
wait -n $LAVA_PID $BOT_PID
echo "[start] Ekta process bondho hoye geche, restart dorkar."
kill $LAVA_PID $BOT_PID 2>/dev/null
exit 1
