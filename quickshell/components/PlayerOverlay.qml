import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Rectangle {
    id: playerRoot
    width: 380
    height: 180
    color: Qt.rgba(0.08, 0.08, 0.12, 0.88)
    radius: 20
    border.color: Qt.rgba(1, 1, 1, 0.12)
    border.width: 1

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 10

        RowLayout {
            spacing: 12
            // Обложка трека / Иконка
            Rectangle {
                width: 50
                height: 50
                radius: 10
                color: Qt.rgba(1, 1, 1, 0.1)
                Text {
                    anchors.centerIn: parent
                    text: "🎵"
                    font.pixelSize: 24
                }
            }

            ColumnLayout {
                spacing: 2
                Text {
                    text: "Track Title"
                    color: "white"
                    font.bold: true
                    font.pixelSize: 15
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                }
                Text {
                    text: "Artist Name"
                    color: "#a0a0a0"
                    font.pixelSize: 12
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                }
            }
        }

        // Эквалайзер (CAVA визуализатор - фейк/заглушка анимированных баров)
        Row {
            Layout.fillWidth: true
            Layout.preferredHeight: 35
            spacing: 6

            Repeater {
                model: 16
                Rectangle {
                    width: 16
                    height: Math.floor(Math.random() * 25) + 5
                    color: Qt.rgba(0.9, 0.4, 0.6, 0.8)
                    radius: 4
                    anchors.bottom: parent.bottom
                }
            }
        }

        // Кнопки управления (через playerctl)
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 20

            Button {
                text: "⏮"
                onClicked: Quickshell.exec("playerctl", ["previous"])
            }
            Button {
                text: "⏯"
                onClicked: Quickshell.exec("playerctl", ["play-pause"])
            }
            Button {
                text: "⏭"
                onClicked: Quickshell.exec("playerctl", ["next"])
            }
        }
    }
}
