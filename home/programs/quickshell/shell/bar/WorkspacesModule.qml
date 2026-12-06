pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import qs.config

Item {
    id: root

    required property ShellScreen screen
    readonly property HyprlandMonitor monitor: Hyprland.monitorFor(screen)
    readonly property int activeId: monitor?.activeWorkspace?.id ?? 1
    readonly property var live: Hyprland.workspaces.values.filter(w => w.id > 0)
    readonly property var ids: [...new Set([1, 2, 3, 4, 5, ...live.map(w => w.id)])].sort((a, b) => a - b)

    function workspace(id) { return live.find(w => w.id === id) ?? null; }

    function appIcons(ws) {
        const seen = new Set();
        return (ws?.toplevels.values ?? [])
            .map(t => t.wayland?.appId ?? t.lastIpcObject?.class ?? "")
            .filter(id => id && !seen.has(id) && seen.add(id))
            .slice(0, 3)
            .map(id => Quickshell.iconPath(DesktopEntries.heuristicLookup(id)?.icon ?? id, "application-x-executable"));
    }

    implicitWidth: row.implicitWidth
    implicitHeight: Style.pillHeight

    Rectangle {
        id: indicator

        readonly property Item target: repeater.itemAt(root.ids.indexOf(root.activeId))

        x: target?.x ?? 0
        anchors.verticalCenter: parent.verticalCenter
        width: target?.width ?? 0
        height: Style.pillHeight
        radius: Theme.radius
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0; color: Theme.primary }
            GradientStop { position: 1; color: Theme.blue }
        }

        layer.enabled: true
        layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: Theme.primary
            shadowBlur: 0.7
            shadowOpacity: 0.55
            shadowVerticalOffset: 2
        }

        Behavior on x { NumberAnimation { duration: Style.slow; easing.type: Easing.OutBack; easing.overshoot: 1.1 } }
        Behavior on width { NumberAnimation { duration: Style.slow; easing.type: Easing.OutCubic } }
    }

    Row {
        id: row
        anchors.verticalCenter: parent.verticalCenter
        spacing: 4

        Repeater {
            id: repeater
            model: root.ids

            Rectangle {
                id: cell

                required property int modelData
                readonly property bool active: modelData === root.activeId
                readonly property HyprlandWorkspace ws: root.workspace(modelData)
                readonly property var icons: root.appIcons(ws)

                width: Math.max(active ? 42 : 30, content.implicitWidth + 18)
                height: Style.pillHeight
                radius: Theme.radius
                color: active ? "transparent"
                     : ws?.urgent ? Theme.alpha(Theme.red, Style.fill)
                     : area.containsMouse ? Theme.alpha(Theme.primary, Style.tint)
                     : Theme.alpha(Theme.surface0, Style.fill)

                Behavior on width { NumberAnimation { duration: Style.slow; easing.type: Easing.OutCubic } }
                Behavior on color { ColorAnimation { duration: Style.fast } }

                Row {
                    id: content
                    anchors.centerIn: parent
                    spacing: 5

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: cell.modelData
                        color: cell.active ? Theme.background : cell.ws ? Theme.foreground : Theme.comment
                        font.family: Theme.mono
                        font.pixelSize: Style.fontBody
                        font.weight: cell.active ? Font.Bold : Font.DemiBold

                        Behavior on color { ColorAnimation { duration: Style.normal } }
                    }

                    Repeater {
                        model: cell.icons

                        IconImage {
                            required property string modelData
                            anchors.verticalCenter: parent.verticalCenter
                            implicitSize: Style.iconSmall
                            source: modelData
                        }
                    }
                }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${cell.modelData} })`)
                }
            }
        }
    }

    WheelHandler {
        onWheel: event => Hyprland.dispatch(`hl.dsp.focus({ workspace = "${event.angleDelta.y > 0 ? "e-1" : "e+1"}" })`)
    }
}
