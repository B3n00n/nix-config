import QtQuick
import QtQuick.Layouts
import qs.config

RowLayout {
    id: root

    property string icon
    property string title
    property string value
    property color accent: Theme.primary
    default property alias trailing: slot.data

    Layout.fillWidth: true
    spacing: 10

    Rectangle {
        implicitWidth: 32
        implicitHeight: 32
        radius: Theme.radius
        color: Theme.alpha(root.accent, Style.highlight)

        Icon {
            anchors.centerIn: parent
            text: root.icon
            color: root.accent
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

    Text {
        visible: root.value !== ""
        text: root.value
        color: root.accent
        font.family: Theme.mono
        font.pixelSize: Style.fontTitle
        font.weight: Font.Bold
    }

    Row {
        id: slot
        spacing: Style.gap
    }
}
