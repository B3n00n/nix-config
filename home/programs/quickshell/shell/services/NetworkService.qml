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
        .sort((a, b) => b.connected - a.connected || strength(b) - strength(a))
        .slice(0, 7)

    readonly property string name: wired ? "Wired" : wifiNetwork?.name ?? "Offline"
    readonly property string icon: wired ? Icons.ethernet : wifiNetwork ? wifiIcon(wifiNetwork) : Icons.wifiOff
    property string address: ""

    function strength(network) {
        const s = network?.signalStrength ?? 0;
        return s > 1 ? s / 100 : s;
    }

    function wifiIcon(network) { return Icons.wifiLevels[Math.min(4, Math.round(strength(network) * 4))]; }

    function toggleWifi() { Networking.wifiEnabled = !Networking.wifiEnabled; }

    function setScanning(enabled) { if (wifi) wifi.scannerEnabled = enabled; }

    function refreshAddress() { addressProc.running = true; }

    onOnlineChanged: refreshAddress()

    Process {
        id: addressProc
        running: true
        command: ["ip", "-4", "-o", "route", "get", "1.1.1.1"]
        stdout: StdioCollector {
            onStreamFinished: root.address = (text.match(/\bsrc (\S+)/) ?? [])[1] ?? ""
        }
    }
}
