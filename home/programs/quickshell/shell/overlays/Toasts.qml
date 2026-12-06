pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.config
import qs.services
import qs.widgets

PanelWindow {
    id: root

    screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
    anchors {
        top: true
        right: true
    }
    margins {
        top: Style.edge
        right: Style.edge
    }
    exclusiveZone: 0
    implicitWidth: 380
    implicitHeight: Math.max(1, list.contentHeight + 24)
    color: "transparent"
    visible: NotificationService.toasts.length > 0 || lingering.running
    mask: Region { item: list.contentItem }
    WlrLayershell.namespace: "quickshell:toasts"

    Timer {
        id: lingering
        interval: Style.slow
        running: NotificationService.toasts.length === 0
    }

    ListView {
        id: list

        anchors.fill: parent
        interactive: false
        spacing: Style.gap
        model: ScriptModel { values: NotificationService.toasts }

        delegate: Item {
            id: slot

            required property var modelData

            width: ListView.view.width
            height: card.implicitHeight

            NotificationCard {
                id: card
                width: parent.width
                entry: slot.modelData
            }

            ParallelAnimation {
                running: true
                NumberAnimation { target: card; property: "x"; from: slot.width; to: 0; duration: Style.slow; easing.type: Easing.OutCubic }
                NumberAnimation { target: card; property: "opacity"; from: 0; to: 1; duration: Style.normal }
            }
        }

        remove: Transition {
            ParallelAnimation {
                NumberAnimation { property: "x"; to: list.width; duration: Style.normal; easing.type: Easing.InCubic }
                NumberAnimation { property: "opacity"; to: 0; duration: Style.normal }
            }
        }
        displaced: Transition {
            NumberAnimation { property: "y"; duration: Style.normal; easing.type: Easing.OutCubic }
        }
    }
}
