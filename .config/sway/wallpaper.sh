#!/bin/bash
WALLPAPER_DIR="$HOME/wallpapers/walls"
menu() {
    find "${WALLPAPER_DIR}" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) | awk '{print "img:"$0}'
}
main() {
    choice=$(menu | rofi -dmenu -p "Select Wallpaper:" -theme ~/.config/rofi/everforest.rasi)
    selected_wallpaper=$(echo "$choice" | sed 's/^img://')
    killall swaybg 2>/dev/null
    swaybg -i "$selected_wallpaper" -m fill &
    cp "$selected_wallpaper" ~/wallpapers/pywallpaper.jpg
    notify-send "Wallpaper" "Changed to $(basename "$selected_wallpaper")" -i "$selected_wallpaper"
}
main
