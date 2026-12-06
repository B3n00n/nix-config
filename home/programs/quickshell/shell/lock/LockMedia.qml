import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

Glass {
    implicitWidth: 360
    implicitHeight: 62
    radius: 22

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 11
        anchors.rightMargin: 13
        spacing: 12

        AlbumArt {
            radius: 12
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1

            Text {
                Layout.fillWidth: true
                text: MediaService.player?.trackTitle ?? ""
                color: Theme.foreground
                elide: Text.ElideRight
                font.family: Theme.sans
                font.pixelSize: Style.fontLabel
                font.weight: Font.DemiBold
            }

            Text {
                Layout.fillWidth: true
                text: MediaService.player?.trackArtist ?? ""
                color: Theme.alpha(Theme.foreground, 0.55)
                elide: Text.ElideRight
                font.family: Theme.sans
                font.pixelSize: Style.fontBody
            }
        }

        MediaControls {}
    }
}
