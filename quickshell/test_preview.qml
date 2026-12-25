import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "./components"

Window {
    id: window
    width: 1280
    height: 720
    visible: true
    color: "#0f0f10"
    title: "AerOS Shell Preview"

    Item {
        id: root
        anchors.fill: parent

        // Временно включаем всё, чтобы увидеть визуал сразу!
        property bool showCarousel: true
        property bool showPlayer: true
        property bool showNetBt: true

        // 1. Карусель обоев
        Loader {
            active: root.showCarousel
            sourceComponent: Component { WallpaperCarousel { anchors.centerIn: parent } }
        }

        // 2. Плеер
        Loader {
            active: root.showPlayer
            sourceComponent: Component { PlayerOverlay { 
                anchors.top: parent.top
                anchors.topMargin: 50
                anchors.horizontalCenter: parent.horizontalCenter 
            } }
        }

        // 3. Wi-Fi / BT
        Loader {
            active: root.showNetBt
            sourceComponent: Component { NetworkBtOverlay { 
                anchors.top: parent.top
                anchors.topMargin: 50
                anchors.right: parent.right
                anchors.rightMargin: 20 
            } }
        }

        Shortcut { sequence: "Super+Ctrl+W"; onActivated: root.showCarousel = !root.showCarousel }
        Shortcut { sequence: "Super+Ctrl+M"; onActivated: root.showPlayer = !root.showPlayer }
        Shortcut { sequence: "Super+Ctrl+N"; onActivated: root.showNetBt = !root.showNetBt }
    }
}
