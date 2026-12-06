import QtQuick
import QtQuick.Layouts
import qs.config

RowLayout {
    id: root

    property string icon: ""
    property string title: ""
    property color accent: Theme.primary
    default property alias trailing: slot.data

    Layout.fillWidth: true
    spacing: 10

    Rectangle {
        implicitWidth: 32
        implicitHeight: 32
        radius: Theme.radius
        color: Theme.alpha(root.accent, 0.18)

        Text {
            anchors.centerIn: parent
            text: root.icon
            color: root.accent
            font.family: Theme.iconFont
            font.pixelSize: Style.iconMedium
        }
    }

    Text {
        Layout.fillWidth: true
        text: root.title
        color: Theme.foreground
        elide: Text.ElideRight
        font.family: Theme.sans
        font.pixelSize: Style.fontTitle
        font.weight: Font.Bold
    }

    Row {
        id: slot
        spacing: Style.gap
    }
}
