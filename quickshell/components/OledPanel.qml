import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: oledPanel

    property bool isTopBar: false
    property bool isExpanded: false
    
    // Смещения для защиты OLED
    property int shiftX: 0
    property int shiftY: 0

    // Тimer для Pixel Shift (каждые 15 минут = 900000 мс)
    Timer {
        interval: 900000
        running: true
        repeat: true
        onTriggered: {
            // Случайный сдвиг от -2 до +2 пикселей
            shiftX = Math.floor(Math.random() * 5) - 2
            shiftY = Math.floor(Math.random() * 5) - 2
        }
    }

    // Применение сдвига к содержимому
    transform: Translate {
        x: oledPanel.shiftX
        y: oledPanel.shiftY
    }
}
