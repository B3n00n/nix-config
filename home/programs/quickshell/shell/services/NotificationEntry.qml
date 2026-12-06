import QtQuick
import Quickshell.Services.Notifications

QtObject {
    id: root

    required property Notification notification
    property bool toast: true
    property real remaining: 1
    readonly property date received: new Date()
    readonly property int timeout: (notification?.expireTimeout ?? 0) > 0 ? notification.expireTimeout
        : notification?.urgency === NotificationUrgency.Critical ? 0 : 6000

    signal removed()

    function hold() { if (countdown.running) countdown.pause(); }
    function release() { if (countdown.paused) countdown.resume(); }

    function retire() {
        toast = false;
        if (notification?.transient) notification.expire();
    }

    property NumberAnimation countdown: NumberAnimation {
        target: root
        property: "remaining"
        from: 1
        to: 0
        duration: root.timeout
        onFinished: root.retire()
    }

    property Connections closed: Connections {
        target: root.notification
        function onClosed() { root.removed(); }
    }

    onNotificationChanged: if (!notification) removed()

    Component.onCompleted: if (toast && timeout > 0) countdown.start()
}
