pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

Pane {
    id: root

    required property color accent

    width: 290

    PaneTitle {
        icon: PowerService.icon
        title: "Battery"
        accent: root.accent

        Text {
            text: `${Math.round(PowerService.level * 100)}%`
            color: root.accent
            font.family: Theme.mono
            font.pixelSize: Style.fontTitle
            font.weight: Font.Bold
        }
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: 10
        radius: 5
        color: Theme.surface1

        Rectangle {
            width: parent.width * PowerService.level
            height: parent.height
            radius: 5
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: Theme.alpha(root.accent, 0.6) }
                GradientStop { position: 1; color: root.accent }
            }
        }
    }

    Text {
        text: PowerService.health ? `${PowerService.status}   ·   health ${PowerService.health}` : PowerService.status
        color: Theme.comment
        font.family: Theme.sans
        font.pixelSize: Style.fontBody
    }

    SectionLabel { text: "Power mode" }

    RowLayout {
        Layout.fillWidth: true
        spacing: Style.gap

        Repeater {
            model: PowerService.profiles

            Rectangle {
                id: option

                required property var modelData
                readonly property bool active: PowerService.profile === modelData.profile

                Layout.fillWidth: true
                implicitHeight: 56
                radius: Theme.radius
                color: active ? Theme.alpha(Theme.primary, 0.22)
                     : mode.containsMouse ? Theme.alpha(Theme.surface1, 0.7) : Theme.alpha(Theme.surface0, Style.fill)
                border.width: active ? 1 : 0
                border.color: Theme.primary

                Behavior on color { ColorAnimation { duration: Style.fast } }

                Column {
                    anchors.centerIn: parent
                    spacing: 2

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: option.modelData.icon
                        color: option.active ? Theme.primary : Theme.foreground
                        font.family: Theme.iconFont
                        font.pixelSize: Style.iconMedium + 2
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: option.modelData.name
                        color: option.active ? Theme.primary : Theme.comment
                        font.family: Theme.sans
                        font.pixelSize: Style.fontSmall
                        font.weight: Font.DemiBold
                    }
                }

                MouseArea {
                    id: mode
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: PowerService.setProfile(option.modelData.profile)
                }
            }
        }
    }
}
