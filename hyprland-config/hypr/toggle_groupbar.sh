#!/usr/bin/env bash

CONFIG="$HOME/.config/hypr/groupbar.conf"

CURRENT=$(grep -E "enabled *= *(true|false)" "$CONFIG" | head -n1)

if echo "$CURRENT" | grep -q "false"; then
  sed -i '0,/enabled *= *false/s//enabled = true/' "$CONFIG"
else
  sed -i '0,/enabled *= *true/s//enabled = false/' "$CONFIG"
fi

hyprctl reload
