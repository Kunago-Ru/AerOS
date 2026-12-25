#!/bin/bash
# Включаем адаптивную оптимизацию железа AerOS
/usr/local/bin/aeros_autotune.sh &

# AerOS v0.3 Engine: Запуск модульной системы

# 1. Запускаем композитор (обязательно первым, чтобы feh не падал)
picom --config /etc/skel/.config/picom/picom.conf &
sleep 1

# 2. Установка обоев
feh --bg-scale --no-fehbg /usr/share/aerOS/images/storm.bg.jpeg &
sleep 1

# 3. Запуск системных модулей и демонов
dunst &
greenclip daemon &
sleep 1

# 4. Запуск виджетов интерфейса aerOS (раскомментируем!)
/usr/local/bin/aeros_layout.sh &
