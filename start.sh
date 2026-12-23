#!/bin/bash
set -e

echo "Starting Lavalink Server in the background..."
java -Xmx512M -jar /app/Lavalink.jar &
LAVALINK_PID=$!

echo "Waiting for Lavalink to initialize on port 2333..."
sleep 12

echo "Starting Groove Music Discord Bot..."
exec node Groove/index.js
