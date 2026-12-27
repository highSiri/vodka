#!/bin/bash
if pgrep -f "waybar -c .*top.jsonc" > /dev/null; then
    pkill -x waybar
    waybar -c ~/vodka/.config/waybar/layer/bottom.jsonc &
else
    pkill -x waybar
    waybar -c ~/vodka/.config/waybar/layer/top.jsonc &
fi

