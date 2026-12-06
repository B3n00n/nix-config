import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: NetworkService.online ? Theme.blue : Theme.red
    icon: NetworkService.icon
    label: NetworkService.name
    pane: Component { NetworkPane {} }

    onClicked: Quickshell.execDetached(Programs.networkEditor)
}
