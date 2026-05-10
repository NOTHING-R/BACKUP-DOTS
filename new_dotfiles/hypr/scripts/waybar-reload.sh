#!/bin/bash

# claude script
case "$1" in
--reload)
  pkill -SIGUSR2 waybar # reload config, no restart
  killall swaync
  swaync &
  hyprctl reload
  ;;
--toggle)
  pkill -SIGUSR1 waybar || waybar &
  ;;
esac

# Main script

# case "$1" in
#     --reload)
#         killall waybar swaync
#         waybar & swaync &
#         sleep 0.3
#         hyprctl reload
#         ;;
#     --toggle)
#         killall waybar || waybar &
#         sleep 0.5
#         hyprctl reload
#         ;;
# esac
