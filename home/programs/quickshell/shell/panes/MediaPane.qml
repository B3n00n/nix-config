import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs.config
import qs.services
import qs.widgets

RowLayout {
    id: root

    readonly property var player: MediaService.player

    spacing: Style.panePadding

    ClippingRectangle {
        implicitWidth: 104
        implicitHeight: 104
        radius: Theme.radius + 2
        color: Theme.surface1

        Text {
            anchors.centerIn: parent
            text: Icons.music
            color: Theme.comment
            font.family: Theme.iconFont
            font.pixelSize: 40
        }

        Image {
            anchors.fill: parent
            source: root.player?.trackArtUrl ?? ""
            sourceSize.width: 208
            sourceSize.height: 208
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
            opacity: status === Image.Ready ? 1 : 0

            Behavior on opacity { NumberAnimation { duration: Style.slow } }
        }
    }

    ColumnLayout {
        Layout.preferredWidth: 250
        Layout.fillHeight: true
        spacing: 4

        Text {
            Layout.fillWidth: true
            text: root.player?.trackTitle ?? ""
            color: Theme.foreground
            elide: Text.ElideRight
            font.family: Theme.sans
            font.pixelSize: Style.fontTitle
            font.weight: Font.Bold
        }

        Text {
            Layout.fillWidth: true
            text: root.player?.trackArtist ?? ""
            color: Theme.green
            elide: Text.ElideRight
            font.family: Theme.sans
            font.pixelSize: Style.fontLabel
        }

        Text {
            Layout.fillWidth: true
            visible: text !== ""
            text: root.player?.trackAlbum ?? ""
            color: Theme.comment
            elide: Text.ElideRight
            font.family: Theme.sans
            font.pixelSize: Style.fontSmall
        }

        Item { Layout.fillHeight: true }

        Rectangle {
            Layout.fillWidth: true
            visible: root.player?.lengthSupported ?? false
            implicitHeight: 4
            radius: 2
            color: Theme.surface1

            Rectangle {
                width: parent.width * MediaService.progress
                height: parent.height
                radius: 2
                color: Theme.green

                Behavior on width { NumberAnimation { duration: 900 } }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            Text {
                text: MediaService.formatTime(root.player?.position ?? 0)
                color: Theme.comment
                font.family: Theme.mono
                font.pixelSize: Style.fontTiny
            }

            Item { Layout.fillWidth: true }

            IconButton { icon: Icons.prev; size: 30; onClicked: root.player.previous() }
            IconButton {
                icon: MediaService.playing ? Icons.pause : Icons.play
                accent: Theme.green
                filled: true
                size: 36
                onClicked: root.player.togglePlaying()
            }
            IconButton { icon: Icons.next; size: 30; onClicked: root.player.next() }

            Item { Layout.fillWidth: true }

            Text {
                text: MediaService.formatTime(root.player?.length ?? 0)
                color: Theme.comment
                font.family: Theme.mono
                font.pixelSize: Style.fontTiny
            }
        }
    }
}
