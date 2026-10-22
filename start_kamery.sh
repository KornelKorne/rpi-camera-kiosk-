#!/bin/bash

while true; do
  WAYLAND_DISPLAY=$(ls /run/user/$(id -u)/wayland-* 2>/dev/null | head -n 1 | xargs basename 2>/dev/null || echo "wayland-0") \
  DISPLAY=:0 \
  XDG_RUNTIME_DIR=/run/user/$(id -u) \
  chromium \
    --kiosk \
    --force-device-scale-factor=1.0 \
    --disable-infobars \
    --noerrdialogs \
    --disable-translate \
    --disable-features=Translate,TranslateUI,TranslateExpress \
    --allow-file-access-from-files \
    --no-first-run \
    --autoplay-policy=no-user-gesture-required \
    --disk-cache-dir=/tmp \
    "file:///home/pi/kamery.html"
  
  sleep 2
done
