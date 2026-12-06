import QtQuick
import qs.config

Rectangle {
    id: root

    property real value
    property color accent: Theme.primary
    property int duration: Style.fast
    property bool animated: true

    implicitHeight: 6
    radius: height / 2
    color: Theme.surface1

    Rectangle {
        width: Math.max(height, root.width * Math.max(0, Math.min(1, root.value)))
        height: parent.height
        radius: parent.radius
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0; color: Theme.alpha(root.accent, 0.65) }
            GradientStop { position: 1; color: root.accent }
        }

        Behavior on width {
            enabled: root.animated
            NumberAnimation { duration: root.duration; easing.type: Easing.OutCubic }
        }
    }
}
