pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import qs.config

Singleton {
    id: root

    property var levels: []

    Process {
        running: MediaService.playing
        command: Programs.visualizer
        stdout: SplitParser {
            onRead: line => root.levels = line.split(";").filter(v => v !== "").map(v => v / 100)
        }
        onRunningChanged: if (!running) root.levels = []
    }
}
