#!/usr/bin/env bash

WALLPAPER="$1"

if [ -z "$WALLPAPER" ]; then
    echo "Usage: change_wallpaper.sh
 /path/to/image"
    exit 1
fi

# 1. Устанавливаем обои через swww с плавным переходом
swww img "$WALLPAPER" --transition-type outer --transition-step 90 --transition-fps 60

# 2. Генерируем палитру Matugen
matugen image "$WALLPAPER"

# 3. Обновляем QuickShell
pkill -USR1 quickshell 2>/dev/null || true
