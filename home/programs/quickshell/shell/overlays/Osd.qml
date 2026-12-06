import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.config
import qs.services

Scope {
    id: root

    property bool brightness: false
    property bool shown: false
    property bool armed: false

    readonly property real value: brightness ? BrightnessService.level : AudioService.volume
    readonly property bool muted: !brightness && AudioService.muted
    readonly property color accent: brightness ? Theme.yellow : muted ? Theme.comment : Theme.lightCyan

    function show(isBrightness) {
        if (!armed) return;
        brightness = isBrightness;
        shown = true;
        hideTimer.restart();
    }

    Connections {
        target: AudioService
        function onVolumeChanged() { root.show(false); }
        function onMutedChanged() { root.show(false); }
    }

    Connections {
        target: BrightnessService
        function onAdjusted() { root.show(true); }
    }

    Timer { interval: 1500; running: true; onTriggered: root.armed = true }
    Timer { id: hideTimer; interval: 1600; onTriggered: root.shown = false }

    PanelWindow {
        screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
        anchors.bottom: true
        margins.bottom: 110
        exclusionMode: ExclusionMode.Ignore
        implicitWidth: 340
        implicitHeight: 90
        color: "transparent"
        visible: root.shown || card.opacity > 0.01
        mask: Region {}
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "quickshell:osd"

        Rectangle {
            id: card

            anchors.horizontalCenter: parent.horizontalCenter
            y: root.shown ? 16 : 40
            width: 300
            height: 58
            radius: height / 2
            color: Theme.alpha(Theme.background, Style.surfaceOpacity)
            border.width: 1
            border.color: Theme.alpha(Theme.primary, 0.45)
            opacity: root.shown ? 1 : 0
            scale: root.shown ? 1 : 0.9

            Behavior on y { NumberAnimation { duration: Style.slow; easing.type: Easing.OutBack } }
            Behavior on opacity { NumberAnimation { duration: Style.normal } }
            Behavior on scale { NumberAnimation { duration: Style.slow; easing.type: Easing.OutBack } }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 22
                anchors.rightMargin: 22
                spacing: 14

                Text {
                    text: root.brightness ? Icons.brightness : AudioService.iconFor(root.value, root.muted)
                    color: root.accent
                    font.family: Theme.iconFont
                    font.pixelSize: Style.iconLarge
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 8
                    radius: 4
                    color: Theme.surface1

                    Rectangle {
                        width: parent.width * Math.min(1, root.value)
                        height: parent.height
                        radius: 4
                        color: root.accent

                        Behavior on width { NumberAnimation { duration: Style.fast; easing.type: Easing.OutCubic } }
                        Behavior on color { ColorAnimation { duration: Style.fast } }
                    }
                }

                Text {
                    Layout.preferredWidth: 38
                    horizontalAlignment: Text.AlignRight
                    text: root.muted ? "—" : Math.round(root.value * 100)
                    color: Theme.foreground
                    font.family: Theme.mono
                    font.pixelSize: Style.fontLabel
                    font.weight: Font.Bold
                }
            }
        }
    }
}
