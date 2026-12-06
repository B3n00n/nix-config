import QtQuick
import QtQuick.Layouts
import qs.config

Item {
    id: root

    property color accent: Theme.primary
    property string icon: ""
    property string label: ""
    property bool bold: false
    property int badge: 0
    property bool showLeading: true
    property Component pane: null
    default property alias leading: slot.data
    readonly property bool hovered: hover.hovered
    readonly property bool open: popup.open

    signal clicked(var mouse)
    signal scrolled(int delta)

    implicitWidth: row.implicitWidth + 24
    implicitHeight: Style.pillHeight

    Rectangle {
        readonly property bool lit: root.hovered || root.open

        anchors.fill: parent
        radius: Theme.radius
        color: lit ? Theme.alpha(root.accent, Style.tint) : Theme.alpha(Theme.surface0, Style.fill)
        border.width: 1
        border.color: lit ? Theme.alpha(root.accent, 0.35) : "transparent"

        Behavior on color { ColorAnimation { duration: Style.slow } }
        Behavior on border.color { ColorAnimation { duration: Style.slow } }
    }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: Style.gap

        Row {
            id: slot
            visible: root.showLeading && children.length > 0
        }

        Text {
            visible: root.icon !== ""
            text: root.icon
            color: root.accent
            font.family: Theme.iconFont
            font.pixelSize: Style.iconSmall
        }

        Text {
            visible: root.label !== ""
            Layout.maximumWidth: 260
            text: root.label
            color: root.accent
            elide: Text.ElideRight
            font.family: Theme.mono
            font.pixelSize: Style.fontBody
            font.weight: root.bold ? Font.DemiBold : Font.Medium
        }

        Rectangle {
            visible: root.badge > 0
            implicitWidth: Math.max(implicitHeight, badgeText.implicitWidth + 8)
            implicitHeight: 16
            radius: implicitHeight / 2
            color: root.accent

            Text {
                id: badgeText
                anchors.centerIn: parent
                text: root.badge > 99 ? "99+" : root.badge
                color: Theme.background
                font.family: Theme.mono
                font.pixelSize: Style.fontTiny
                font.weight: Font.Bold
            }
        }
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: mouse => root.clicked(mouse)
        onWheel: wheel => root.scrolled(wheel.angleDelta.y)
    }

    HoverPopup {
        id: popup
        target: root
        content: root.pane
        anchorHovered: root.hovered
    }
}
