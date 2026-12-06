import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import qs.config
import qs.services
import qs.widgets

WlSessionLockSurface {
    id: root

    required property LockContext context

    property bool entered
    readonly property bool shown: entered && !context.unlocking

    readonly property string greeting: {
        const hour = clock.hours;
        const name = Quickshell.env("USER");
        const part = hour < 5 ? "Good night" : hour < 12 ? "Good morning" : hour < 18 ? "Good afternoon" : "Good evening";
        return `${part}, ${name.charAt(0).toUpperCase()}${name.slice(1)}`;
    }

    component ClockText: Text {
        color: Theme.foreground
        font.family: Theme.sans
        font.pixelSize: Style.fontClock
        font.weight: Font.DemiBold
    }

    color: Theme.background

    Component.onCompleted: Qt.callLater(() => entered = true)

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Item {
        id: backdrop
        anchors.fill: parent
        visible: false

        Image {
            anchors.fill: parent
            source: Theme.wallpaper
            fillMode: Image.PreserveAspectCrop
            sourceSize.width: root.width
            sourceSize.height: root.height
        }

        ScreencopyView {
            anchors.fill: parent
            captureSource: root.screen
            visible: hasContent
        }
    }

    MultiEffect {
        anchors.fill: parent
        source: backdrop
        blurEnabled: true
        blurMax: 64
        blur: root.shown ? 1 : 0
        brightness: root.shown ? -0.4 : 0
        saturation: root.shown ? -0.15 : 0

        Behavior on blur { NumberAnimation { duration: Style.gentle; easing.type: Easing.OutCubic } }
        Behavior on brightness { NumberAnimation { duration: Style.gentle; easing.type: Easing.OutCubic } }
        Behavior on saturation { NumberAnimation { duration: Style.gentle; easing.type: Easing.OutCubic } }
    }

    Rectangle {
        anchors.fill: parent
        opacity: root.shown ? 1 : 0
        gradient: Gradient {
            GradientStop { position: 0; color: Theme.alpha(Theme.background, 0.45) }
            GradientStop { position: 0.3; color: "transparent" }
            GradientStop { position: 0.7; color: "transparent" }
            GradientStop { position: 1; color: Theme.alpha(Theme.background, 0.6) }
        }

        Behavior on opacity { NumberAnimation { duration: Style.gentle } }
    }

    Item {
        anchors.fill: parent
        opacity: root.shown ? 1 : 0
        scale: root.shown ? 1 : 0.97

        Behavior on opacity { NumberAnimation { duration: Style.slow; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: Style.gentle; easing.type: Easing.OutCubic } }

        Column {
            id: centre
            anchors.centerIn: parent
            spacing: 4

            Row {
                anchors.horizontalCenter: parent.horizontalCenter

                ClockText {
                    text: Qt.formatDateTime(clock.date, "HH")
                }

                ClockText {
                    text: ":"
                    color: root.context.accent
                    bottomPadding: 8

                    Behavior on color { ColorAnimation { duration: Style.normal } }

                    SequentialAnimation on opacity {
                        running: root.shown
                        loops: Animation.Infinite
                        NumberAnimation { to: 0.35; duration: 1000; easing.type: Easing.InOutSine }
                        NumberAnimation { to: 1; duration: 1000; easing.type: Easing.InOutSine }
                    }
                }

                ClockText {
                    text: Qt.formatDateTime(clock.date, "mm")
                }
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.formatDateTime(clock.date, "dddd, d MMMM")
                color: Theme.alpha(Theme.foreground, 0.65)
                font.family: Theme.sans
                font.pixelSize: Style.fontTitle
                font.letterSpacing: 0.5
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                topPadding: 2
                bottomPadding: 30
                text: root.greeting
                color: Theme.primaryLight
                font.family: Theme.sans
                font.pixelSize: Style.fontTitle + 1
                font.weight: Font.Medium
                font.letterSpacing: 0.4
            }

            PasswordField {
                anchors.horizontalCenter: parent.horizontalCenter
                context: root.context
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                topPadding: 10
                spacing: 6
                opacity: root.context.capsLock ? 1 : 0

                Behavior on opacity { NumberAnimation { duration: Style.fast } }

                Icon {
                    anchors.verticalCenter: parent.verticalCenter
                    text: Icons.capsLock
                    color: Theme.yellow
                    font.pixelSize: Style.iconSmall
                }

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Caps Lock is on"
                    color: Theme.yellow
                    font.family: Theme.sans
                    font.pixelSize: Style.fontBody
                }
            }
        }

        Sleeper {
            x: Math.round(parent.width / 4 - width / 2)
            anchors.verticalCenter: centre.verticalCenter
            source: Qt.resolvedUrl("../assets/lock.gif")
            playing: root.shown
            hop: root.context.unlocking
            offset: root.shown ? 0 : 24
        }

        LockStatus {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 32
        }

        LockMedia {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 36
            visible: MediaService.active
        }

        SessionActions {
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 32
        }
    }
}
