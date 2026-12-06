import QtQuick
import Quickshell
import qs.config

PopupWindow {
    id: root

    required property Item target
    property Component content
    property bool anchorHovered
    property bool open

    readonly property bool wanted: content !== null && (anchorHovered || cardHover.hovered)
    readonly property int margin: 14

    anchor.item: target
    anchor.rect.width: target.width
    anchor.rect.height: target.height + Style.popupOffset
    anchor.edges: Edges.Bottom
    anchor.gravity: Edges.Bottom

    implicitWidth: card.width + margin * 2
    implicitHeight: card.height + margin * 2
    color: "transparent"
    visible: open || card.opacity > 0.01

    onWantedChanged: {
        if (wanted) {
            closeTimer.stop();
            if (!open) openTimer.restart();
        } else {
            openTimer.stop();
            closeTimer.restart();
        }
    }

    Timer { id: openTimer; interval: 140; onTriggered: root.open = true }
    Timer { id: closeTimer; interval: 260; onTriggered: root.open = false }

    Card {
        id: card

        x: root.margin
        y: root.margin + (root.open ? 0 : -12)
        width: loader.width + Style.panePadding * 2
        height: loader.height + Style.panePadding * 2
        radius: Theme.radius + 4
        opacity: root.open ? 1 : 0
        scale: root.open ? 1 : 0.94
        transformOrigin: Item.Top

        Behavior on opacity { NumberAnimation { duration: Style.normal; easing.type: Easing.OutCubic } }
        Behavior on y { NumberAnimation { duration: Style.slow; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: Style.slow; easing.type: Easing.OutBack } }

        HoverHandler { id: cardHover }

        Loader {
            id: loader
            anchors.centerIn: parent
            active: root.wanted || root.visible
            sourceComponent: root.content
        }
    }
}
