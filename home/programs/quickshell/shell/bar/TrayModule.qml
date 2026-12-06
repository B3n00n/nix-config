pragma ComponentBehavior: Bound
import QtQuick
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import qs.config
import qs.widgets

Rectangle {
    id: root

    visible: SystemTray.items.values.length > 0
    implicitWidth: icons.implicitWidth + 16
    implicitHeight: Style.pillHeight
    radius: Theme.radius
    color: Theme.alpha(Theme.surface0, Style.fill)

    TrayMenu {
        id: menu
    }

    Row {
        id: icons
        anchors.centerIn: parent
        spacing: 10

        Repeater {
            model: SystemTray.items

            IconImage {
                id: icon

                required property SystemTrayItem modelData

                anchors.verticalCenter: parent.verticalCenter
                implicitSize: Style.iconMedium
                source: modelData.icon
                opacity: modelData.status === Status.Passive ? 0.6 : 1
                scale: area.containsMouse ? 1.15 : 1

                Behavior on scale { NumberAnimation { duration: Style.fast; easing.type: Easing.OutBack } }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                    cursorShape: Qt.PointingHandCursor
                    onClicked: mouse => {
                        const item = icon.modelData;
                        if (mouse.button === Qt.MiddleButton) {
                            item.secondaryActivate();
                        } else if (mouse.button === Qt.RightButton || item.onlyMenu) {
                            if (item.hasMenu) menu.show(item.menu, icon);
                        } else {
                            item.activate();
                        }
                    }
                    onWheel: wheel => icon.modelData.scroll(wheel.angleDelta.y, false)
                }
            }
        }
    }
}
