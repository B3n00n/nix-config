import QtQuick
import Quickshell.Widgets
import qs.config
import qs.services

ClippingRectangle {
    id: root

    property int size: 40
    property color iconColor: Theme.primary
    property int iconSize: Style.iconLarge

    implicitWidth: size
    implicitHeight: size
    color: Theme.surface1

    Icon {
        anchors.centerIn: parent
        text: Icons.music
        color: root.iconColor
        font.pixelSize: root.iconSize
    }

    Image {
        anchors.fill: parent
        source: MediaService.player?.trackArtUrl ?? ""
        sourceSize.width: root.size * 2
        sourceSize.height: root.size * 2
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        opacity: status === Image.Ready ? 1 : 0

        Behavior on opacity { NumberAnimation { duration: Style.slow } }
    }
}
