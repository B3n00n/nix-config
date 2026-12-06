pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.config
import qs.services
import qs.widgets

Pane {
    component VolumeRow: RowLayout {
        id: row

        required property PwNode node
        required property string icon
        required property color accent
        required property bool muted
        required property real volume

        Layout.fillWidth: true
        spacing: 12

        IconButton {
            icon: row.icon
            accent: row.accent
            filled: !row.muted
            onClicked: AudioService.toggleMute(row.node)
        }

        Slider {
            Layout.fillWidth: true
            accent: row.muted ? Theme.comment : row.accent
            value: row.volume
            onMoved: v => AudioService.setVolume(row.node, v)
        }
    }

    width: 320

    PaneTitle {
        icon: AudioService.icon
        title: "Sound"
        value: Style.percent(AudioService.volume)
        accent: Theme.lightCyan
    }

    VolumeRow {
        node: AudioService.sink
        icon: AudioService.icon
        accent: Theme.lightCyan
        muted: AudioService.muted
        volume: AudioService.volume
    }

    VolumeRow {
        visible: AudioService.source !== null
        node: AudioService.source
        icon: AudioService.micMuted ? Icons.micOff : Icons.mic
        accent: Theme.purple
        muted: AudioService.micMuted
        volume: AudioService.micVolume
    }

    SectionLabel { text: "Output" }

    Repeater {
        model: AudioService.sinks

        ListRow {
            required property PwNode modelData
            readonly property string name: AudioService.nodeName(modelData)

            icon: AudioService.nodeIcon(modelData)
            title: name
            selected: modelData === AudioService.sink
            accent: Theme.lightCyan
            onClicked: AudioService.makeDefault(modelData)
        }
    }
}
