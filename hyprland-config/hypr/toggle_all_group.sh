#!/usr/bin/env bash

# Get all window addresses in current workspace
windows=$(hyprctl clients -j | jq -r '.[] | select(.workspace.id == (hyprctl activeworkspace -j | jq .id)) | .address')

# Count windows
count=$(echo "$windows" | wc -l)

# If less than 2 windows → do nothing
[ "$count" -lt 2 ] && exit

# Check if current window is already grouped
grouped=$(hyprctl activewindow -j | jq '.grouped')

if [ "$grouped" = "true" ]; then
  # UNGROUP all
  for w in $windows; do
    hyprctl dispatch ungroup
  done
else
  # GROUP all windows together
  first=1
  for w in $windows; do
    if [ $first -eq 1 ]; then
      hyprctl dispatch focuswindow address:$w
      first=0
    else
      hyprctl dispatch focuswindow address:$w
      hyprctl dispatch togglegroup
    fi
  done
fi
