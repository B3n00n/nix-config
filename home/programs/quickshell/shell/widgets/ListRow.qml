import QtQuick
import QtQuick.Layouts
import qs.config

Rectangle {
    id: root

    property string icon: ""
    property string title: ""
    property string subtitle: ""
    property bool selected: false
    property color accent: Theme.primary

    signal clicked()

    Layout.fillWidth: true
    implicitHeight: subtitle !== "" ? 46 : 36
    radius: Theme.radius
    color: selected ? Theme.alpha(accent, 0.18) : area.containsMouse ? Theme.alpha(Theme.surface1, Style.fill) : "transparent"
    border.width: selected ? 1 : 0
    border.color: Theme.alpha(accent, 0.6)

    Behavior on color { ColorAnimation { duration: Style.fast } }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 10

        Text {
            visible: root.icon !== ""
            text: root.icon
            color: root.selected ? root.accent : Theme.comment
            font.family: Theme.iconFont
            font.pixelSize: Style.iconMedium
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1

            Text {
                Layout.fillWidth: true
                text: root.title
                color: Theme.foreground
                elide: Text.ElideRight
                font.family: Theme.sans
                font.pixelSize: Style.fontLabel
                font.weight: root.selected ? Font.DemiBold : Font.Normal
            }

            Text {
                Layout.fillWidth: true
                visible: root.subtitle !== ""
                text: root.subtitle
                color: Theme.comment
                elide: Text.ElideRight
                font.family: Theme.sans
                font.pixelSize: Style.fontSmall
            }
        }

        Text {
            visible: root.selected
            text: Icons.check
            color: root.accent
            font.family: Theme.iconFont
            font.pixelSize: Style.fontLabel
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
