pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import qs.config

Singleton {
    id: root

    readonly property var devices: Networking.devices.values
    readonly property var wired: devices.find(d => d.type === DeviceType.Wired && d.connected) ?? null
    readonly property var wifi: devices.find(d => d.type === DeviceType.Wifi) ?? null
    readonly property var wifiNetwork: wifi?.networks.values.find(n => n.connected) ?? null
    readonly property bool online: wired !== null || wifiNetwork !== null
    readonly property bool wifiEnabled: Networking.wifiEnabled
    readonly property var networks: (wifi?.networks.values ?? [])
        .filter(n => n.name)
        .sort((a, b) => b.connected - a.connected || b.signalStrength - a.signalStrength)
        .slice(0, 7)

    readonly property string name: wired ? "Ethernet" : wifiNetwork?.name ?? "Offline"
    readonly property string icon: wired ? Icons.ethernet : wifiNetwork ? wifiIcon(wifiNetwork) : Icons.wifiOff
    property string address

    function wifiIcon(network) { return Icons.wifiLevels[Math.round(network.signalStrength * 4)]; }

    function toggleWifi() { Networking.wifiEnabled = !Networking.wifiEnabled; }

    function setScanning(enabled) { if (wifi) wifi.scannerEnabled = enabled; }

    function refreshAddress() { addressProc.running = true; }

    onOnlineChanged: refreshAddress()

    Process {
        id: addressProc
        running: true
        command: Programs.routeSource
        stdout: StdioCollector {
            onStreamFinished: root.address = (text.match(/\bsrc (\S+)/) ?? [])[1] ?? ""
        }
    }
}
