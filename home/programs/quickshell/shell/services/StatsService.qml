pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    readonly property int samples: 45

    property real cpu: 0
    property var cpuHistory: []
    property real memUsed: 0
    property real memTotal: 1
    readonly property real mem: memUsed / memTotal
    property var memHistory: []
    property real temperature: -1
    property string thermalZone: ""

    property var previous: null

    function push(history, value) { return history.concat([value]).slice(-samples); }

    function sample() {
        stat.reload();
        meminfo.reload();
        if (thermalZone) thermal.reload();
    }

    FileView {
        id: stat
        path: "/proc/stat"
        onLoaded: {
            const fields = text().slice(0, text().indexOf("\n")).split(/\s+/).slice(1).map(Number);
            const idle = fields[3] + fields[4];
            const total = fields.reduce((a, b) => a + b, 0);
            if (root.previous) {
                const elapsed = total - root.previous.total;
                root.cpu = elapsed > 0 ? 1 - (idle - root.previous.idle) / elapsed : 0;
                root.cpuHistory = root.push(root.cpuHistory, root.cpu);
            }
            root.previous = { idle, total };
        }
    }

    FileView {
        id: meminfo
        path: "/proc/meminfo"
        onLoaded: {
            const kib = key => Number(text().match(new RegExp(`^${key}:\\s+(\\d+)`, "m"))?.[1] ?? 0);
            root.memTotal = kib("MemTotal") / 1048576;
            root.memUsed = root.memTotal - kib("MemAvailable") / 1048576;
            root.memHistory = root.push(root.memHistory, root.mem);
        }
    }

    FileView {
        id: thermal
        path: root.thermalZone
        onLoaded: root.temperature = Number(text()) / 1000
    }

    Process {
        running: true
        command: ["sh", "-c", "for z in /sys/class/thermal/thermal_zone*; do [ \"$(cat $z/type)\" = x86_pkg_temp ] && echo $z/temp && break; done; true"]
        stdout: StdioCollector { onStreamFinished: root.thermalZone = text.trim() }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.sample()
    }
}
