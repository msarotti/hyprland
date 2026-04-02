#!/usr/bin/env bash

# Check if an external monitor is connected
if hyprctl monitors | grep -q "ID [1-9]"; then
    if [ "$1" = "close" ]; then
        hyprctl keyword monitor "eDP-1, disable"
    else
        hyprctl keyword monitor "eDP-1, preferred, 0x1440, 1.5"
    fi
else
    # If no external monitor, always keep eDP-1 enabled regardless of lid
    hyprctl keyword monitor "eDP-1, preferred, 0x0, 1.5"
fi
