import QtQuick
import Quickshell
import qs.config
import qs.panes
import qs.services
import qs.widgets

BarButton {
    accent: Theme.purple
    bold: true
    icon: NotificationService.doNotDisturb ? Icons.bellOff : ""
    label: Qt.formatDateTime(clock.date, "HH:mm  ddd dd MMM")
    badge: NotificationService.count
    pane: Component { ClockPane {} }

    onClicked: mouse => {
        if (mouse.button === Qt.RightButton) NotificationService.doNotDisturb = !NotificationService.doNotDisturb;
        else if (mouse.button === Qt.MiddleButton) NotificationService.clear();
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
