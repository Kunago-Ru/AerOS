import QtQuick
import QtQuick.Layouts
import Quickshell
import "../services"

Rectangle {
    id: card
    
    property string windowId: ""
    property bool isCompact: SmartGridManager.isCompactMode

    // Плавная анимация сжатия/расширения
    Behavior on implicitWidth { NumberAnimation { duration: 250; easing.type: Easing.OutCubic } }
    Behavior on implicitHeight { NumberAnimation { duration: 250; easing.type: Easing.OutCubic } }

    color: Qt.rgba(0.07, 0.07, 0.1, 0.82)
    border.color: Qt.rgba(1, 1, 1, 0.12)
    border.width: 1
    radius: 16

    Component.onCompleted: {
        if (windowId !== "") SmartGridManager.registerWindow(windowId)
    }

    Component.onDestruction: {
        if (windowId !== "") SmartGridManager.unregisterWindow(windowId)
    }
}
