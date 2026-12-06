import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: AudioService.muted ? Theme.comment : Theme.lightCyan
    icon: AudioService.icon
    label: AudioService.muted ? "Muted" : `${Math.round(AudioService.volume * 100)}%`
    pane: Component { AudioPane {} }

    onClicked: mouse => mouse.button === Qt.RightButton
        ? Quickshell.execDetached(Programs.audioMixer) : AudioService.toggleMute(AudioService.sink)
    onScrolled: delta => AudioService.step(delta > 0 ? 0.05 : -0.05)
}
