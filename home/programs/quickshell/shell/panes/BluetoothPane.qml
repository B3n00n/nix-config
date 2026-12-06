pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Bluetooth
import qs.config
import qs.services
import qs.widgets

Pane {
    spacing: 8

    PaneTitle {
        icon: BluetoothService.icon
        title: "Bluetooth"
        accent: Theme.cyan

        Toggle {
            checked: BluetoothService.enabled
            onToggled: BluetoothService.toggle()
        }
    }

    Text {
        visible: BluetoothService.enabled && BluetoothService.devices.length === 0
        text: "No paired devices"
        color: Theme.comment
        font.family: Theme.sans
        font.pixelSize: Style.fontBody
    }

    Repeater {
        model: BluetoothService.enabled ? BluetoothService.devices : []

        ListRow {
            required property BluetoothDevice modelData

            icon: BluetoothService.deviceIcon(modelData)
            title: modelData.name
            subtitle: BluetoothService.deviceStatus(modelData)
            selected: modelData.connected
            accent: Theme.cyan
            onClicked: BluetoothService.toggleDevice(modelData)
        }
    }

    ListRow {
        icon: Icons.cog
        title: "Bluetooth settings"
        onClicked: Quickshell.execDetached(Programs.bluetoothManager)
    }
}
