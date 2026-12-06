import QtQuick
import qs.config

Row {
    id: root

    readonly property var buttons: [suspend, reboot, poweroff]
    readonly property var active: buttons.find(b => b.hot)

    spacing: 10

    Text {
        anchors.verticalCenter: parent.verticalCenter
        rightPadding: 6
        text: root.active?.hint ?? ""
        color: root.active?.armed ? Theme.red : Theme.alpha(Theme.foreground, 0.7)
        font.family: Theme.sans
        font.pixelSize: Style.fontBody
        opacity: root.active ? 1 : 0

        Behavior on opacity { NumberAnimation { duration: Style.fast } }
    }

    SessionButton {
        id: suspend
        icon: Icons.sleep
        label: "Suspend"
        command: ["systemctl", "suspend"]
    }

    SessionButton {
        id: reboot
        icon: Icons.restart
        label: "Restart"
        command: ["systemctl", "reboot"]
        confirm: true
    }

    SessionButton {
        id: poweroff
        icon: Icons.power
        label: "Power off"
        command: ["systemctl", "poweroff"]
        confirm: true
    }
}
