import QtQuick
import qs.config

Item {
    id: root

    property real value
    property color accent: Theme.primary
    readonly property bool dragging: area.pressed

    signal moved(real value)

    implicitWidth: 220
    implicitHeight: 22

    function commit(v) { moved(Math.max(0, Math.min(1, v))); }

    ProgressBar {
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width
        value: root.value
        accent: root.accent
        animated: !root.dragging
    }

    Rectangle {
        x: Math.min(1, root.value) * (root.width - width)
        anchors.verticalCenter: parent.verticalCenter
        width: area.pressed || area.containsMouse ? 18 : 14
        height: width
        radius: width / 2
        color: Theme.foreground
        border.width: 3
        border.color: root.accent

        Behavior on width { NumberAnimation { duration: Style.fast } }
        Behavior on x {
            enabled: !root.dragging
            NumberAnimation { duration: Style.fast; easing.type: Easing.OutCubic }
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onPressed: mouse => root.commit(mouse.x / width)
        onPositionChanged: mouse => { if (pressed) root.commit(mouse.x / width); }
        onWheel: wheel => root.commit(root.value + (wheel.angleDelta.y > 0 ? 0.05 : -0.05))
    }
}
