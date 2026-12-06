pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.config
import qs.services
import qs.widgets

RowLayout {
    spacing: Style.panePadding

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    ColumnLayout {
        Layout.alignment: Qt.AlignTop
        spacing: Style.paneSpacing

        Text {
            text: Qt.formatTime(clock.date, "HH:mm:ss")
            color: Theme.foreground
            font.family: Theme.mono
            font.pixelSize: Style.fontDisplay
            font.weight: Font.Bold
        }

        Text {
            text: Qt.formatDate(clock.date, "dddd, d MMMM yyyy")
            color: Theme.comment
            font.family: Theme.sans
            font.pixelSize: Style.fontLabel
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.topMargin: 4
            implicitHeight: 1
            color: Theme.alpha(Theme.comment, 0.4)
        }

        Calendar { today: clock.date }
    }

    Rectangle {
        Layout.fillHeight: true
        implicitWidth: 1
        color: Theme.alpha(Theme.comment, 0.4)
    }

    ColumnLayout {
        Layout.alignment: Qt.AlignTop
        Layout.preferredWidth: 360
        Layout.fillHeight: true
        spacing: Style.paneSpacing

        PaneTitle {
            icon: NotificationService.doNotDisturb ? Icons.bellOff : Icons.bell
            title: "Notifications"

            IconButton {
                icon: Icons.trash
                size: 28
                visible: NotificationService.count > 0
                onClicked: NotificationService.clear()
            }

            Toggle {
                anchors.verticalCenter: parent.verticalCenter
                checked: !NotificationService.doNotDisturb
                onToggled: NotificationService.doNotDisturb = !NotificationService.doNotDisturb
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            visible: NotificationService.count === 0

            Column {
                anchors.centerIn: parent
                spacing: Style.gap

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: Icons.bellOff
                    color: Theme.alpha(Theme.comment, 0.6)
                    font.family: Theme.iconFont
                    font.pixelSize: 36
                }

                Text {
                    text: "All caught up"
                    color: Theme.comment
                    font.family: Theme.sans
                    font.pixelSize: Style.fontLabel
                }
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.maximumHeight: 420
            visible: NotificationService.count > 0
            clip: true
            spacing: Style.gap
            boundsBehavior: Flickable.StopAtBounds
            model: ScriptModel { values: NotificationService.entries }

            delegate: NotificationCard {
                required property var modelData
                width: ListView.view.width
                entry: modelData
                compact: true
            }

            add: Transition { NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Style.normal } }
            remove: Transition { NumberAnimation { property: "opacity"; to: 0; duration: Style.normal } }
            displaced: Transition {
                ParallelAnimation {
                    NumberAnimation { property: "y"; duration: Style.normal; easing.type: Easing.OutCubic }
                    NumberAnimation { property: "opacity"; to: 1; duration: Style.normal }
                }
            }
        }
    }
}
