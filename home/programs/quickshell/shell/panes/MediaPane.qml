import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

RowLayout {
    id: root

    readonly property var player: MediaService.player

    spacing: Style.panePadding

    AlbumArt {
        size: 104
        radius: Theme.radius + 2
        iconColor: Theme.comment
        iconSize: 40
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

        ProgressBar {
            Layout.fillWidth: true
            visible: root.player?.lengthSupported ?? false
            implicitHeight: 4
            value: MediaService.progress
            accent: Theme.green
            duration: 900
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

            MediaControls { accent: Theme.green }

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
