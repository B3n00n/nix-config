import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

Pane {
    component Stat: RowLayout {
        property string icon
        property string title
        property string value
        property color accent

        Layout.fillWidth: true
        spacing: 8

        Text {
            text: parent.icon
            color: parent.accent
            font.family: Theme.iconFont
            font.pixelSize: Style.iconMedium
        }
        Text {
            Layout.fillWidth: true
            text: parent.title
            color: Theme.foreground
            font.family: Theme.sans
            font.pixelSize: Style.fontLabel
            font.weight: Font.DemiBold
        }
        Text {
            text: parent.value
            color: parent.accent
            font.family: Theme.mono
            font.pixelSize: Style.fontLabel
            font.weight: Font.Bold
        }
    }

    Stat {
        icon: Icons.cpu
        title: "Processor"
        value: `${Math.round(StatsService.cpu * 100)}%`
        accent: Theme.lightCyan
    }
    Sparkline {
        Layout.fillWidth: true
        values: StatsService.cpuHistory
        accent: Theme.lightCyan
    }

    Stat {
        Layout.topMargin: 4
        icon: Icons.memory
        title: "Memory"
        value: `${StatsService.memUsed.toFixed(1)} / ${StatsService.memTotal.toFixed(1)} GiB`
        accent: Theme.purple
    }
    Sparkline {
        Layout.fillWidth: true
        values: StatsService.memHistory
        accent: Theme.purple
    }

    Stat {
        Layout.topMargin: 4
        visible: StatsService.temperature >= 0
        icon: Icons.thermometer
        title: "Package temperature"
        value: `${Math.round(StatsService.temperature)}°C`
        accent: StatsService.temperature > 85 ? Theme.red : StatsService.temperature > 70 ? Theme.yellow : Theme.green
    }
}
