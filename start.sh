#!/bin/bash
set -e

echo "Cleaning old youtube-plugin jars..."
if [ -d "./plugins" ]; then
  rm -f ./plugins/youtube-plugin-1.11.4.jar
fi

echo "Starting Lavalink Server..."
java -jar Lavalink.jar
