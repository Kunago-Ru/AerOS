import QtQuick
import Quickshell

pragma Singleton

Item {
    id: root

    // Список активных оверлеев
    property var activeWindows: []
    property bool isCompactMode: activeWindows.length > 1

    function registerWindow(windowName) {
        if (!activeWindows.includes(windowName)) {
            var list = activeWindows.slice()
            list.push(windowName)
            activeWindows = list
        }
    }

    function unregisterWindow(windowName) {
        var idx = activeWindows.indexOf(windowName)
        if (idx !== -1) {
            var list = activeWindows.slice()
            list.splice(idx, 1)
            activeWindows = list
        }
    }
}
