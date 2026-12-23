#!/bin/bash
set -e

echo "Cleaning old youtube-plugin jars..."
if [ -d "./plugins" ]; then
  rm -f ./plugins/youtube-plugin-1.11.4.jar
fi

echo "Starting Lavalink Server in the background..."
java -jar Lavalink.jar &
LAVALINK_PID=$!

echo "Waiting for Lavalink to initialize on port 2333..."
for i in $(seq 1 45); do
  if curl -sf http://127.0.0.1:2333/version > /dev/null 2>&1; then
    echo "Lavalink is ready!"
    break
  fi
  sleep 1
done

echo "Starting Groove Music Discord Bot..."
if [ -f "index.js" ]; then
  node index.js
elif [ -f "src/index.js" ]; then
  node src/index.js
elif [ -f "package.json" ]; then
  npm start
else
  echo "Bot entry file not found (index.js / src/index.js / package.json). Keeping Lavalink alive."
  wait $LAVALINK_PID
fi
