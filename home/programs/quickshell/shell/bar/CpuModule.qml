import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: StatsService.cpu > 0.85 ? Theme.red : Theme.lightCyan
    icon: Icons.cpu
    label: `${Math.round(StatsService.cpu * 100)}%`
    pane: Component { StatsPane {} }

    onClicked: Quickshell.execDetached(Programs.systemMonitor)
}
