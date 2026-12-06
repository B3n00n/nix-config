import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: AudioService.accent
    icon: AudioService.icon
    label: AudioService.muted ? "Muted" : Style.percent(AudioService.volume)
    pane: Component { AudioPane {} }

    onClicked: mouse => mouse.button === Qt.RightButton
        ? Quickshell.execDetached(Programs.audioMixer) : AudioService.toggleMute(AudioService.sink)
    onScrolled: delta => AudioService.step(delta > 0 ? 0.05 : -0.05)
}
