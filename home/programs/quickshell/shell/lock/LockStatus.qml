import QtQuick
import qs.config
import qs.services
import qs.widgets

Glass {
    id: root

    readonly property color tone: Theme.alpha(Theme.foreground, 0.8)

    implicitWidth: row.implicitWidth + 28
    implicitHeight: 34

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 14

        Icon {
            anchors.verticalCenter: parent.verticalCenter
            text: NetworkService.icon
            color: NetworkService.online ? root.tone : Theme.red
        }

        Row {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 6
            visible: PowerService.present

            Icon {
                anchors.verticalCenter: parent.verticalCenter
                text: PowerService.icon
                color: PowerService.critical ? Theme.red : PowerService.charging ? Theme.green : root.tone
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: Style.percent(PowerService.level)
                color: root.tone
                font.family: Theme.sans
                font.pixelSize: Style.fontBody
                font.weight: Font.Medium
            }
        }
    }
}
