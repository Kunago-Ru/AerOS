#!/bin/bash

while true; do
    # Получаем имя текущего трека и исполнителя (если ничего не играет — пишем "Нет музыки")
    TRACK_INFO=$(playerctl metadata --format "{{ artist }} - {{ title }}" 2>/dev/null)
    if [ -z "$TRACK_INFO" ]; then
        TRACK_INFO="Музыка не запущена"
    fi

    # Выводим маленькое аккуратное окошко с кнопками управления
    # Геометрия: ширина 300, высота 90. Ставим в правый верхний угол под системную инфу (+1000+450)
    yad --form \
        --title="aerOS_music" \
        --text="🎵 $TRACK_INFO" \
        --undecorated \
        --fixed \
        --skip-taskbar \
        --geometry=300x90+1000+450 \
        --columns=3 \
        --field="⏮️":BTN "playerctl previous" \
        --field="⏸️/▶️":BTN "playerctl play-pause" \
        --field="⏭️":BTN "playerctl next" \
        --button="Выход:1" \
        --timeout=5 --timeout-indicator=none # Обновляем инфу о треке каждые 5 секунд
        --class="aerOS_modules"
    # Если закрыли окно крестиком или по тайм-ауту — цикл запустит его заново с обновленным треком
done
