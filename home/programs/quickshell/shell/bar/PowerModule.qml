import QtQuick
import Quickshell
import qs.config
import qs.widgets

BarButton {
    accent: Theme.red
    icon: Icons.power

    onClicked: Quickshell.execDetached(Programs.powerMenu)
}
