import QtQuick
import qs.config
import qs.services

Row {
    id: root

    property color accent: Theme.primary
    readonly property var player: MediaService.player

    spacing: Style.gap

    IconButton {
        anchors.verticalCenter: parent.verticalCenter
        icon: Icons.prev
        size: 30
        onClicked: root.player.previous()
    }

    IconButton {
        anchors.verticalCenter: parent.verticalCenter
        icon: MediaService.playing ? Icons.pause : Icons.play
        accent: root.accent
        filled: true
        size: 36
        onClicked: root.player.togglePlaying()
    }

    IconButton {
        anchors.verticalCenter: parent.verticalCenter
        icon: Icons.next
        size: 30
        onClicked: root.player.next()
    }
}
