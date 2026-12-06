import QtQuick
import Quickshell
import qs.config
import qs.widgets

Glass {
    id: root

    property string icon
    property string label
    property var command
    property bool confirm
    property bool armed

    readonly property bool hot: area.containsMouse || armed
    readonly property string hint: armed ? `Click again to ${label.toLowerCase()}` : label

    implicitWidth: 42
    implicitHeight: 42
    color: armed ? Theme.alpha(Theme.red, 0.22)
        : area.containsMouse ? Theme.alpha(Theme.surface1, 0.75)
        : baseColor
    border.color: armed ? Theme.alpha(Theme.red, 0.7) : hot ? Theme.alpha(Theme.foreground, 0.18) : baseBorder
    scale: area.pressed ? 0.92 : 1

    Behavior on scale { NumberAnimation { duration: Style.fast } }

    Icon {
        anchors.centerIn: parent
        text: root.icon
        color: root.armed ? Theme.red : Theme.alpha(Theme.foreground, root.hot ? 1 : 0.75)
        font.pixelSize: Style.iconMedium + 2

        Behavior on color { ColorAnimation { duration: Style.fast } }
    }

    Timer {
        id: disarm
        interval: 3000
        onTriggered: root.armed = false
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            if (root.confirm && !root.armed) {
                root.armed = true;
                disarm.restart();
                return;
            }
            root.armed = false;
            Quickshell.execDetached(root.command);
        }
    }
}
