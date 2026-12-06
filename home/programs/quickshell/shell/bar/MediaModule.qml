import QtQuick
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    visible: MediaService.active
    accent: Theme.green
    icon: MediaService.playing ? "" : Icons.pause
    showLeading: MediaService.playing
    label: MediaService.title
    pane: Component { MediaPane {} }

    onClicked: mouse => mouse.button === Qt.RightButton
        ? MediaService.player.next() : MediaService.player.togglePlaying()
    onScrolled: delta => delta > 0 ? MediaService.player.previous() : MediaService.player.next()

    VisualizerBars {
        levels: VisualizerService.levels
        accent: Theme.green
    }
}
