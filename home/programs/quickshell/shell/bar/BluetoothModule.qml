import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: !BluetoothService.enabled ? Theme.comment : BluetoothService.connected.length > 0 ? Theme.cyan : Theme.blue
    icon: BluetoothService.icon
    label: BluetoothService.summary
    pane: Component { BluetoothPane {} }

    onClicked: mouse => mouse.button === Qt.RightButton
        ? Quickshell.execDetached(Programs.bluetoothManager) : BluetoothService.toggle()
}
