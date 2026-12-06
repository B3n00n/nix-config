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
        value: Style.percent(PowerService.level)
        accent: root.accent
    }

    ProgressBar {
        Layout.fillWidth: true
        implicitHeight: 10
        value: PowerService.level
        accent: root.accent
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
                     : mode.containsMouse ? Theme.alpha(Theme.surface1, Style.fill) : Theme.alpha(Theme.surface0, Style.fill)
                border.width: active ? 1 : 0
                border.color: Theme.primary

                Behavior on color { ColorAnimation { duration: Style.fast } }

                Column {
                    anchors.centerIn: parent
                    spacing: 2

                    Icon {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: option.modelData.icon
                        color: option.active ? Theme.primary : Theme.foreground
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
