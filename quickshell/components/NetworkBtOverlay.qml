import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Rectangle {
    id: netBtRoot
    width: 320
    height: 160
    color: Qt.rgba(0.08, 0.08, 0.12, 0.88)
    radius: 20
    border.color: Qt.rgba(1, 1, 1, 0.12)
    border.width: 1

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        // Переключатель Wi-Fi
        Rectangle {
            Layout.fillWidth: true
            height: 55
            radius: 12
            color: Qt.rgba(1, 1, 1, 0.06)

            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                Text { text: "📶 Wi-Fi"; color: "white"; font.pixelSize: 14; font.bold: true }
                Item { Layout.fillWidth: true }
                Button {
                    text: "Настройки"
                    onClicked: Quickshell.exec("nm-connection-editor", [])
                }
            }
        }

        // Переключатель Bluetooth
        Rectangle {
            Layout.fillWidth: true
            height: 55
            radius: 12
            color: Qt.rgba(1, 1, 1, 0.06)

            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                Text { text: "🎧 Bluetooth"; color: "white"; font.pixelSize: 14; font.bold: true }
                Item { Layout.fillWidth: true }
                Button {
                    text: "Устройства"
                    onClicked: Quickshell.exec("blueman-manager", [])
                }
            }
        }
    }
}
