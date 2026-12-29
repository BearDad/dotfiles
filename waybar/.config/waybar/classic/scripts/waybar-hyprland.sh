#!/bin/bash
while inotifywait -e close_write ~/.config/waybar/classic/config.jsonc ~/.config/waybar/classic/style.css; do
    killall -SIGUSR2 waybar
done
