#!/bin/bash

# Запускаем маленькое окошко-кнопку без заголовка, которая всегда на заднем плане (как обои)
yad --form \
    --title="aerOS_launcher" \
    --text="      ☰\n Apps" \
    --undecorated \
    --fixed \
    --skip-taskbar \
    --geometry=100x150+30+30 \
    --columns=1 \
    --button="Открыть:0" \
    --close-on-unfocus \
    --class="aerOS_modules"

# Если на кнопку нажали (или закрыли), вызываем телефонное меню Rofi
rofi -show drun -theme sidebar -show-icons

# После закрытия меню Rofi, перезапускаем кнопку, чтобы она снова сидела на столе
exec "$0"
