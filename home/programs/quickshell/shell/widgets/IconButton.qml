import QtQuick
import qs.config

Rectangle {
    id: root

    property string icon: ""
    property color accent: Theme.primary
    property bool filled: false
    property int size: 32

    signal clicked()

    implicitWidth: size
    implicitHeight: size
    radius: size / 2
    color: filled ? accent : area.containsMouse ? Theme.alpha(accent, 0.2) : Theme.alpha(Theme.surface1, Style.fill)
    scale: area.pressed ? 0.9 : 1

    Behavior on color { ColorAnimation { duration: Style.fast } }
    Behavior on scale { NumberAnimation { duration: Style.fast } }

    Text {
        anchors.centerIn: parent
        text: root.icon
        color: root.filled ? Theme.background : Theme.foreground
        font.family: Theme.iconFont
        font.pixelSize: Math.round(root.size * 0.5)
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
