#!/bin/bash

# Окошко настроек. Ширина 300, высота 120. Сажаем в правый нижний угол (+1000+600)
yad --form \
    --title="aerOS_sys" \
    --text="⚙️ Быстрые настройки AerOS" \
    --undecorated \
    --fixed \
    --skip-taskbar \
    --geometry=300x120+1000+600 \
    --columns=2 \
    --field="🔊 Звук +":BTN "amixer set Master 5%+" \
    --field="🔇 Звук -":BTN "amixer set Master 5%-" \
    --field="☀️ Яркость +":BTN "brightnessctl set +10%" \
    --field="🌙 Яркость -":BTN "brightnessctl set 10%-" \
    --field="🔒 Блок экрана":BTN "i3lock -c 111111" \
    --field="🛑 Выключение":BTN "poweroff" \
    --button="Выход:1"
    --class="aerOS_modules"
# Перезапуск, если окно случайно закроется
exec "$0"
