#!/usr/bin/env sh

# Terminate already running bar instances
killall -q polybar

# Wait until the processes have been shut down
while pgrep -u $(id -u) -x polybar >/dev/null; do sleep 1; done

# for multimonitor
if type xrandr >/dev/null; then
  for m in $(polybar --list-monitors | cut -d: -f1); do
    MONITOR=$m polybar --reload example & disown
  done
else
  polybar --reload example & disown
fi
