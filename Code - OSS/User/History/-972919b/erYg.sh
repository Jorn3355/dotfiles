#!/bin/bash

# Give Hyprland a bit more time to initialize
sleep 2

# Get connected monitor names
CONNECTED=$(hyprctl monitors -j | jq -r '.[].name')

if echo "$CONNECTED" | grep -q "HDMI-A-1"; then
    hyprctl keyword monitor "HDMI-A-2,1920x1080@120,0x0,1"
    hyprctl keyword monitor "eDP-1, disable"
    hyprctl dispatch workspace 1
else
    hyprctl keyword monitor "eDP-1,1920x1080@60,0x0,1"
    hyprctl dispatch workspace 1
fi
