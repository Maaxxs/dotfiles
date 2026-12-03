#!/bin/bash

NOTIFY=0
# seconds
UPDATE_INTERVAL=60
# brightness file, also shown in i3status
STATUS_FILE="$HOME/.config/i3status/dell_brightness"

while true; do
  old_brightness=$(head -n1 "$STATUS_FILE" | tr -d '\n')

  if ddcutil detect --terse | grep "U2725QE" &>/dev/null; then
    # $ ddcutil getvcp 10 --terse
    # VCP 10 C 49 100
    current_brightness=$(ddcutil getvcp 10 --terse | cut -d ' ' -f 4)
    if [[ "$current_brightness" -ne "$old_brightness" ]]; then
      echo "$current_brightness" > "$HOME/.config/i3status/dell_brightness"
      kill -SIGUSR1 i3status
      [[ "$NOTIFY" -eq 1 ]] && notify-send "Monitor Brightness Change" "New brightness: $current_brightness"
    fi
  fi
  sleep "$UPDATE_INTERVAL"
done
