import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: root
    implicitWidth: 640
    implicitHeight: 450
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        radius: 22
        color: Qt.rgba(0.08, 0.08, 0.11, 0.94)
        border.color: Qt.rgba(0.48, 0.64, 0.97, 0.35)
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 28
            spacing: 16

            RowLayout {
                Layout.fillWidth: true
                ColumnLayout {
                    spacing: 4
                    Text { text: "⚡ Welcome to AerOS v0.2.75!"; color: "#7aa2f7"; font.bold: true; font.pixelSize: 22 }
                    Text { text: "Codename: \"Benihime Aratame\" • Wayland + Hyprland + QuickShell"; color: "#a9b1d6"; font.pixelSize: 13 }
                }
                Item { Layout.fillWidth: true }
                Rectangle {
                    width: 32; height: 32; radius: 16
                    color: closeArea.containsMouse ? Qt.rgba(1, 0.3, 0.3, 0.25) : Qt.rgba(1, 1, 1, 0.08)
                    Text { anchors.centerIn: parent; text: "✕"; color: "#c0caf5"; font.bold: true }
                    MouseArea { id: closeArea; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Qt.quit() }
                }
            }

            Rectangle { Layout.fillWidth: true; height: 1; color: Qt.rgba(1, 1, 1, 0.1) }

            Text {
                Layout.fillWidth: true; wrapMode: Text.WordWrap; color: "#c0caf5"; font.pixelSize: 14; lineHeight: 1.35
                text: "A clean, quiet workspace built for smooth high-refresh-rate performance and zero background noise.\nThis OS was developed by 1 developer, so if you see a bug, please report it on GitHub :)"
            }

            RowLayout {
                Layout.fillWidth: true; spacing: 12
                Rectangle {
                    Layout.fillWidth: true; height: 44; radius: 12
                    color: wallArea.containsMouse ? Qt.rgba(0.48, 0.64, 0.97, 0.35) : Qt.rgba(0.48, 0.64, 0.97, 0.2)
                    border.color: "#7aa2f7"; border.width: 1
                    Text { anchors.centerIn: parent; text: "🎨 Wallpapers (Ctrl+Super+T)"; color: "#ffffff"; font.bold: true; font.pixelSize: 13 }
                    MouseArea { id: wallArea; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Quickshell.execDetached(["bash", "-c", "~/.config/quickshell/ii/scripts/colors/switchwall.sh"]) }
                }
                Rectangle {
                    Layout.fillWidth: true; height: 44; radius: 12
                    color: appArea.containsMouse ? Qt.rgba(1, 1, 1, 0.16) : Qt.rgba(1, 1, 1, 0.08)
                    border.color: Qt.rgba(1, 1, 1, 0.15); border.width: 1
                    Text { anchors.centerIn: parent; text: "🚀 Applications (Super)"; color: "#ffffff"; font.bold: true; font.pixelSize: 13 }
                    MouseArea { id: appArea; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Quickshell.execDetached(["fuzzel"]) }
                }
            }

            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; radius: 14
                color: Qt.rgba(0, 0, 0, 0.28); border.color: Qt.rgba(1, 1, 1, 0.08); border.width: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 16; spacing: 7
                    Text { text: "Quick Shortcuts:"; color: "#7aa2f7"; font.bold: true; font.pixelSize: 13 }
                    Text { text: "• Super / Top-Left Bar — Open Application Launcher (Fuzzel)"; color: "#a9b1d6"; font.pixelSize: 12 }
                    Text { text: "• Super + 1..7 — Switch Workspaces (like browser tabs)"; color: "#a9b1d6"; font.pixelSize: 12 }
                    Text { text: "• Super + Q — Open Kitty Terminal"; color: "#a9b1d6"; font.pixelSize: 12 }
                    Text { text: "• Super + C — Close Active Window"; color: "#a9b1d6"; font.pixelSize: 12 }
                    Text { text: "• Ctrl + Super + R — Reload QuickShell UI"; color: "#a9b1d6"; font.pixelSize: 12 }
                }
            }
        }
    }
}
