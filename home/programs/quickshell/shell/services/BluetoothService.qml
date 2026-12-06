pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Bluetooth
import qs.config

Singleton {
    id: root

    readonly property BluetoothAdapter adapter: Bluetooth.defaultAdapter
    readonly property bool enabled: adapter?.enabled ?? false
    readonly property var devices: (adapter?.devices.values ?? [])
        .filter(d => d.paired || d.connected)
        .sort((a, b) => b.connected - a.connected || a.name.localeCompare(b.name))
    readonly property var connected: devices.filter(d => d.connected)

    readonly property string icon: !enabled ? Icons.bluetoothOff : connected.length > 0 ? Icons.bluetoothOn : Icons.bluetooth
    readonly property string summary: connected.length === 1 ? connected[0].name
        : connected.length > 1 ? `${connected.length}` : ""

    function toggle() { if (adapter) adapter.enabled = !adapter.enabled; }

    function toggleDevice(device) { device.connected ? device.disconnect() : device.connect(); }

    function deviceIcon(device) { return device.icon.includes("audio") ? Icons.headphones : Icons.bluetooth; }

    function deviceStatus(device) {
        if (device.connected)
            return device.batteryAvailable ? `Connected · ${Math.round(device.battery * 100)}%` : "Connected";
        return device.state === BluetoothDeviceState.Connecting ? "Connecting…" : "Paired";
    }
}
