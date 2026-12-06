pragma ComponentBehavior: Bound
import QtQuick
import qs.config

Row {
    id: root

    property var levels: []
    property color accent: Theme.primary
    property int count: 8

    height: Style.iconSmall
    spacing: 2

    Repeater {
        model: root.count

        Rectangle {
            required property int index

            anchors.bottom: parent.bottom
            width: 3
            height: Math.max(3, (root.levels[index] ?? 0) * root.height)
            radius: 1.5
            color: root.accent
        }
    }
}
