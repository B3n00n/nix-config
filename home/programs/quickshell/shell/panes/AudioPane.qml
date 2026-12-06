pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.config
import qs.services
import qs.widgets

Pane {
    width: 320

    PaneTitle {
        icon: AudioService.icon
        title: "Sound"
        accent: Theme.lightCyan

        Text {
            text: `${Math.round(AudioService.volume * 100)}%`
            color: Theme.lightCyan
            font.family: Theme.mono
            font.pixelSize: Style.fontTitle
            font.weight: Font.Bold
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 12

        IconButton {
            icon: AudioService.icon
            accent: Theme.lightCyan
            filled: !AudioService.muted
            onClicked: AudioService.toggleMute(AudioService.sink)
        }
        Slider {
            Layout.fillWidth: true
            accent: AudioService.muted ? Theme.comment : Theme.lightCyan
            value: AudioService.volume
            onMoved: v => AudioService.setVolume(AudioService.sink, v)
        }
    }

    RowLayout {
        Layout.fillWidth: true
        visible: AudioService.source !== null
        spacing: 12

        IconButton {
            icon: AudioService.micMuted ? Icons.micOff : Icons.mic
            accent: Theme.purple
            filled: !AudioService.micMuted
            onClicked: AudioService.toggleMute(AudioService.source)
        }
        Slider {
            Layout.fillWidth: true
            accent: AudioService.micMuted ? Theme.comment : Theme.purple
            value: AudioService.micVolume
            onMoved: v => AudioService.setVolume(AudioService.source, v)
        }
    }

    SectionLabel { text: "Output" }

    Repeater {
        model: AudioService.sinks

        ListRow {
            required property PwNode modelData
            readonly property string name: AudioService.nodeName(modelData)

            icon: name.toLowerCase().match(/head|buds|airpod/) ? Icons.headphones : Icons.speaker
            title: name
            selected: modelData === AudioService.sink
            accent: Theme.lightCyan
            onClicked: AudioService.makeDefault(modelData)
        }
    }
}
