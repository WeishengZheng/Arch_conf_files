#!/bin/bash
# Wallpaper script — managed by vsHyprland-Manager
sleep 1
awww-daemon &
sleep 0.5
awww img "$HOME/Downloads/wallpaperRI3.jpg" \
    --transition-type left \
    --transition-pos 0.5,0.5 \
    --transition-duration 2.0
