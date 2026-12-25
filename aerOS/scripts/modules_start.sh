#!/bin/bash
killall -q conky
killall -q polybar
while pgrep -u $UID -x conky,polybar >/dev/null; do sleep 1; done
polybar main 2>&1 &
conky -c ~/.config/aerOS/modules/time.conf &
echo "Экосистема AerOS запущена!"
