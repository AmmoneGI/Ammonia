import Quickshell
import Quickshell.Wayland
import QtQuick

ShellRoot {
    PanelWindow {
        anchors.top: true
        anchors.left: true
        anchors.right: true
        implicitHeight: 32
        color: "#3d5473"

        Text {
            id: clock
            anchors.centerIn: parent
            color: "#f2f2f2"
            font.pixelSize: 12
            text: Qt.formatDateTime(new Date(), "ddd dd MMM HH:mm")

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clock.text = Qt.formatDateTime(new Date(), "ddd dd MMM HH:mm")
            }
        }
    }
}