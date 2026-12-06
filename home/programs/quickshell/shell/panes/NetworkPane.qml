pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import qs.config
import qs.services
import qs.widgets

Pane {
    spacing: 8

    Component.onCompleted: {
        NetworkService.refreshAddress();
        NetworkService.setScanning(true);
    }
    Component.onDestruction: NetworkService.setScanning(false)

    PaneTitle {
        icon: NetworkService.icon
        title: NetworkService.wired ? "Ethernet" : NetworkService.wifiNetwork?.name ?? "Disconnected"
        accent: NetworkService.online ? Theme.blue : Theme.red

        Toggle {
            visible: NetworkService.wifi !== null
            checked: NetworkService.wifiEnabled
            onToggled: NetworkService.toggleWifi()
        }
    }

    Text {
        visible: NetworkService.address !== ""
        text: NetworkService.wired?.linkSpeed > 0
            ? `${NetworkService.address}  ·  ${NetworkService.wired.linkSpeed} Mb/s` : NetworkService.address
        color: Theme.comment
        font.family: Theme.mono
        font.pixelSize: Style.fontBody
    }

    SectionLabel {
        visible: NetworkService.wifiEnabled && NetworkService.networks.length > 0
        text: "Wi-Fi"
    }

    Repeater {
        model: NetworkService.wifiEnabled ? NetworkService.networks : []

        ListRow {
            required property var modelData

            icon: NetworkService.wifiIcon(modelData)
            title: modelData.name
            subtitle: modelData.connected ? "Connected" : modelData.known ? "Saved" : ""
            selected: modelData.connected
            accent: Theme.blue
            onClicked: {
                if (modelData.connected) modelData.disconnect();
                else if (modelData.known) modelData.connect();
                else Quickshell.execDetached(Programs.networkEditor);
            }
        }
    }

    ListRow {
        icon: Icons.cog
        title: "Network settings"
        onClicked: Quickshell.execDetached(Programs.networkEditor)
    }
}
