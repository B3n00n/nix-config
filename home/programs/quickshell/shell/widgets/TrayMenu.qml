pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import qs.config

PopupWindow {
    id: root

    property var stack: []
    readonly property QsMenuHandle current: stack.length > 0 ? stack[stack.length - 1] : null

    function show(menu, item) {
        anchor.item = item;
        stack = [menu];
        visible = true;
    }

    function close() {
        visible = false;
        stack = [];
    }

    anchor.edges: Edges.Bottom
    anchor.gravity: Edges.Bottom
    anchor.rect.width: anchor.item?.width ?? 0
    anchor.rect.height: (anchor.item?.height ?? 0) + Style.popupOffset + 6
    implicitWidth: card.width
    implicitHeight: card.height
    color: "transparent"

    HyprlandFocusGrab {
        active: root.visible
        windows: [root]
        onCleared: root.close()
    }

    QsMenuOpener {
        id: opener
        menu: root.current
    }

    Rectangle {
        id: card

        width: 240
        height: list.implicitHeight + 12
        radius: Theme.radius + 2
        color: Theme.alpha(Theme.background, Style.surfaceOpacity)
        border.width: 1
        border.color: Theme.alpha(Theme.primary, 0.45)

        ColumnLayout {
            id: list

            anchors.fill: parent
            anchors.margins: 6
            spacing: 2

            ListRow {
                visible: root.stack.length > 1
                icon: Icons.chevronLeft
                title: "Back"
                onClicked: root.stack = root.stack.slice(0, -1)
            }

            Repeater {
                model: opener.children

                Item {
                    id: entry

                    required property QsMenuEntry modelData

                    Layout.fillWidth: true
                    implicitHeight: modelData.isSeparator ? 9 : 32

                    Rectangle {
                        visible: entry.modelData.isSeparator
                        anchors.centerIn: parent
                        width: parent.width - 12
                        height: 1
                        color: Theme.alpha(Theme.comment, 0.4)
                    }

                    Rectangle {
                        visible: !entry.modelData.isSeparator
                        anchors.fill: parent
                        radius: Theme.radius
                        color: area.containsMouse && entry.modelData.enabled ? Theme.alpha(Theme.primary, 0.18) : "transparent"

                        Behavior on color { ColorAnimation { duration: Style.fast } }

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 10

                            Text {
                                visible: entry.modelData.buttonType !== QsMenuButtonType.None
                                text: entry.modelData.checkState === Qt.Checked ? Icons.check : ""
                                Layout.preferredWidth: Style.iconSmall
                                color: Theme.primary
                                font.family: Theme.iconFont
                                font.pixelSize: Style.iconSmall
                            }

                            IconImage {
                                visible: entry.modelData.icon !== ""
                                implicitSize: Style.iconMedium
                                source: entry.modelData.icon
                            }

                            Text {
                                Layout.fillWidth: true
                                text: entry.modelData.text.replace(/_(?!_)/g, "")
                                color: entry.modelData.enabled ? Theme.foreground : Theme.comment
                                elide: Text.ElideRight
                                font.family: Theme.sans
                                font.pixelSize: Style.fontLabel
                            }

                            Text {
                                visible: entry.modelData.hasChildren
                                text: Icons.chevronRight
                                color: Theme.comment
                                font.family: Theme.iconFont
                                font.pixelSize: Style.iconSmall
                            }
                        }

                        MouseArea {
                            id: area
                            anchors.fill: parent
                            hoverEnabled: true
                            enabled: entry.modelData.enabled
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                if (entry.modelData.hasChildren) {
                                    root.stack = [...root.stack, entry.modelData];
                                } else {
                                    entry.modelData.triggered();
                                    root.close();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
