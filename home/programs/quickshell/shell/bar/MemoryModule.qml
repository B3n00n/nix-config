import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: StatsService.mem > 0.9 ? Theme.red : Theme.purple
    icon: Icons.memory
    label: `${Math.round(StatsService.mem * 100)}%`
    pane: Component { StatsPane {} }

    onClicked: Quickshell.execDetached(Programs.systemMonitor)
}
