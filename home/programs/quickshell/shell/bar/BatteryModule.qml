pragma ComponentBehavior: Bound
import QtQuick
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    id: root

    readonly property color levelColor: PowerService.charging || PowerService.full ? Theme.green
        : PowerService.level <= 0.15 ? Theme.red
        : PowerService.level <= 0.3 ? Theme.yellow : Theme.lightGreen

    visible: PowerService.present
    accent: levelColor
    icon: PowerService.icon
    label: `${Math.round(PowerService.level * 100)}%`
    pane: Component { BatteryPane { accent: root.levelColor } }

    SequentialAnimation on opacity {
        running: PowerService.critical
        loops: Animation.Infinite
        onRunningChanged: if (!running) root.opacity = 1
        NumberAnimation { to: 0.45; duration: 700; easing.type: Easing.InOutSine }
        NumberAnimation { to: 1; duration: 700; easing.type: Easing.InOutSine }
    }
}
