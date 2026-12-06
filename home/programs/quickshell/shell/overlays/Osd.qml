import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.config
import qs.services
import qs.widgets

Scope {
    id: root

    property bool brightness
    property bool shown
    property bool armed

    readonly property real value: brightness ? BrightnessService.level : AudioService.volume
    readonly property bool muted: !brightness && AudioService.muted
    readonly property color accent: brightness ? Theme.yellow : AudioService.accent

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

        Card {
            id: card

            anchors.horizontalCenter: parent.horizontalCenter
            y: root.shown ? 16 : 40
            width: 300
            height: 58
            radius: height / 2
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

                Icon {
                    text: root.brightness ? Icons.brightness : AudioService.iconFor(root.value, root.muted)
                    color: root.accent
                    font.pixelSize: Style.iconLarge
                }

                ProgressBar {
                    Layout.fillWidth: true
                    implicitHeight: 8
                    value: root.value
                    accent: root.accent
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
