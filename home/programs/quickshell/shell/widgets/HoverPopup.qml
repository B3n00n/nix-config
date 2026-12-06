import QtQuick
import Quickshell
import qs.config

PopupWindow {
    id: popup

    required property Item target
    property Component content: null
    property bool anchorHovered: false
    property bool open: false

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

    Timer { id: openTimer; interval: 140; onTriggered: popup.open = true }
    Timer { id: closeTimer; interval: 260; onTriggered: popup.open = false }

    Rectangle {
        id: card

        x: popup.margin
        y: popup.margin + (popup.open ? 0 : -12)
        width: loader.width + Style.panePadding * 2
        height: loader.height + Style.panePadding * 2
        radius: Theme.radius + 4
        color: Theme.alpha(Theme.background, Style.surfaceOpacity)
        border.width: 1
        border.color: Theme.alpha(Theme.primary, 0.45)
        opacity: popup.open ? 1 : 0
        scale: popup.open ? 1 : 0.94
        transformOrigin: Item.Top

        Behavior on opacity { NumberAnimation { duration: Style.normal; easing.type: Easing.OutCubic } }
        Behavior on y { NumberAnimation { duration: Style.slow; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: Style.slow; easing.type: Easing.OutBack } }

        HoverHandler { id: cardHover }

        Loader {
            id: loader
            anchors.centerIn: parent
            active: popup.wanted || popup.visible
            sourceComponent: popup.content
        }
    }
}
