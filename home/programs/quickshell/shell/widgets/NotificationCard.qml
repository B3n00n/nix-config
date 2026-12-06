pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications
import qs.config
import qs.services

Rectangle {
    id: root

    required property var entry
    property bool compact: false

    readonly property Notification notification: entry.notification
    readonly property color accent: notification?.urgency === NotificationUrgency.Critical ? Theme.red
        : notification?.urgency === NotificationUrgency.Low ? Theme.blue : Theme.primary
    readonly property string iconSource: notification?.image
        || Quickshell.iconPath(notification?.appIcon || DesktopEntries.heuristicLookup(notification?.appName ?? "")?.icon || "", true)
    readonly property var actions: (notification?.actions ?? []).filter(a => a.identifier !== "default" && a.text)

    function age() {
        const minutes = Math.floor((clock.date - entry.received) / 60000);
        if (minutes < 1) return "now";
        if (minutes < 60) return `${minutes}m`;
        return Qt.formatTime(entry.received, "HH:mm");
    }

    implicitWidth: 360
    implicitHeight: content.implicitHeight + (compact ? 20 : 28)
    radius: Theme.radius + (compact ? 0 : 4)
    color: compact ? Theme.alpha(Theme.surface0, area.containsMouse ? 0.9 : Style.fill)
        : Theme.alpha(Theme.background, Style.surfaceOpacity)
    border.width: compact ? 0 : 1
    border.color: Theme.alpha(accent, 0.5)
    clip: true

    Behavior on color { ColorAnimation { duration: Style.fast } }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onEntered: root.entry.hold()
        onExited: root.entry.release()
        onClicked: mouse => mouse.button === Qt.RightButton
            ? root.notification?.dismiss() : NotificationService.activate(root.entry)
    }

    RowLayout {
        id: content

        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: root.compact ? 10 : 14
        spacing: 12

        Item {
            Layout.alignment: Qt.AlignTop
            implicitWidth: root.compact ? 32 : 40
            implicitHeight: implicitWidth

            Rectangle {
                anchors.fill: parent
                visible: image.status !== Image.Ready
                radius: Theme.radius
                color: Theme.alpha(root.accent, 0.18)

                Text {
                    anchors.centerIn: parent
                    text: Icons.bell
                    color: root.accent
                    font.family: Theme.iconFont
                    font.pixelSize: Style.iconMedium
                }
            }

            ClippingRectangle {
                anchors.fill: parent
                radius: Theme.radius
                color: "transparent"

                Image {
                    id: image
                    anchors.fill: parent
                    source: root.iconSource
                    sourceSize.width: 80
                    sourceSize.height: 80
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 3

            RowLayout {
                Layout.fillWidth: true
                spacing: Style.gap

                Text {
                    Layout.fillWidth: true
                    text: `${root.notification?.appName || "Notification"}  ·  ${root.age()}`
                    color: Theme.comment
                    elide: Text.ElideRight
                    font.family: Theme.sans
                    font.pixelSize: Style.fontSmall
                    font.weight: Font.DemiBold
                }

                Text {
                    text: Icons.close
                    color: close.containsMouse ? Theme.red : Theme.comment
                    font.family: Theme.iconFont
                    font.pixelSize: Style.iconSmall

                    MouseArea {
                        id: close
                        anchors.fill: parent
                        anchors.margins: -4
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.notification?.dismiss()
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.notification?.summary ?? ""
                color: Theme.foreground
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
                font.family: Theme.sans
                font.pixelSize: Style.fontLabel
                font.weight: Font.Bold
            }

            Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.notification?.body ?? ""
                color: Theme.alpha(Theme.foreground, 0.8)
                textFormat: Text.StyledText
                wrapMode: Text.Wrap
                maximumLineCount: root.compact ? 2 : 4
                elide: Text.ElideRight
                font.family: Theme.sans
                font.pixelSize: Style.fontBody
                onLinkActivated: link => Qt.openUrlExternally(link)
            }

            Flow {
                Layout.fillWidth: true
                Layout.topMargin: 4
                visible: root.actions.length > 0 && !root.compact
                spacing: Style.gap

                Repeater {
                    model: root.actions

                    Rectangle {
                        id: button

                        required property NotificationAction modelData

                        implicitWidth: label.implicitWidth + 24
                        implicitHeight: 28
                        radius: Theme.radius
                        color: action.containsMouse ? Theme.alpha(root.accent, 0.25) : Theme.alpha(Theme.surface1, Style.fill)

                        Behavior on color { ColorAnimation { duration: Style.fast } }

                        Text {
                            id: label
                            anchors.centerIn: parent
                            text: button.modelData.text
                            color: Theme.foreground
                            font.family: Theme.sans
                            font.pixelSize: Style.fontBody
                            font.weight: Font.DemiBold
                        }

                        MouseArea {
                            id: action
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: button.modelData.invoke()
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        visible: !root.compact && root.entry.toast && root.entry.timeout > 0
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 1
        width: (parent.width - 2) * root.entry.remaining
        height: 2
        radius: 1
        color: root.accent
    }
}
