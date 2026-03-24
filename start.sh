#!/bin/sh
set -e

mkdir -p /data
export HOME=/data
export DISPLAY=:99

Xvfb :99 -screen 0 1280x720x24 &
sleep 2

x11vnc -display :99 -forever -shared -nopw -listen 0.0.0.0 &

exec /usr/games/widelands --homedir=/data
