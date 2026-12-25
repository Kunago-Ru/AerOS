import Qt.labs.folderlistmodel
import QtCore
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: carouselRoot
    width: 600
    height: 140
    color: Qt.rgba(0.1, 0.1, 0.1, 0.85)
    radius: 20
    border.color: Qt.rgba(1, 1, 1, 0.15)
    border.width: 1

    FolderListModel {
        id: wallpaperModel
        folder: "file://" + StandardPaths.writableLocation(StandardPaths.PicturesLocation) + "/Wallpapers"
        nameFilters: ["*.jpg", "*.png", "*.jpeg", "*.webp"]
        showDirs: false
    }

    ListView {
        id: listView
        anchors.fill: parent
        anchors.margins: 15
        orientation: ListView.Horizontal
        spacing: 15
        clip: true
        model: wallpaperModel

        delegate: Item {
            width: 160
            height: 110

            Rectangle {
                id: card
                anchors.fill: parent
                radius: 12
                clip: true
                color: "black"
                border.color: mouseArea.containsMouse ? "#ffffff" : "transparent"
                border.width: 2

                Behavior on scale { NumberAnimation { duration: 150 } }
                scale: mouseArea.containsMouse ? 1.03 : 1.0

                Image {
                    anchors.fill: parent
                    source: filePath
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        Quickshell.exec("bash", [
                            StandardPaths.writableLocation(StandardPaths.HomeLocation) + "/.config/hypr/scripts/change_wallpaper.sh",
                            filePath
                        ])
                    }
                }
            }
        }
    }
}
