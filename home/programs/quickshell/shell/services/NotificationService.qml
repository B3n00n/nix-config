pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    property bool doNotDisturb: false
    property var entries: []
    readonly property var toasts: entries.filter(e => e.toast)
    readonly property int count: entries.length

    function clear() { entries.slice().forEach(e => e.notification?.dismiss()); }

    function activate(entry) {
        const action = entry.notification?.actions.find(a => a.identifier === "default");
        if (action) action.invoke();
        else entry.notification?.dismiss();
    }

    function remove(entry) {
        if (!entries.includes(entry)) return;
        entries = entries.filter(e => e !== entry);
        entry.destroy(1000);
    }

    NotificationServer {
        keepOnReload: true
        persistenceSupported: true
        actionsSupported: true
        imageSupported: true
        bodySupported: true
        bodyMarkupSupported: true
        bodyHyperlinksSupported: true

        onNotification: notification => {
            notification.tracked = true;
            const entry = entryComponent.createObject(root, {
                notification,
                toast: !root.doNotDisturb || notification.urgency === NotificationUrgency.Critical
            });
            entry.removed.connect(() => root.remove(entry));
            root.entries = [entry, ...root.entries];
        }
    }

    Component {
        id: entryComponent
        NotificationEntry {}
    }
}
