pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property string device: ""
    property real maximum: 1
    property real level: -1

    signal adjusted()

    Process {
        running: true
        command: ["sh", "-c", "for d in /sys/class/backlight/*; do [ -e \"$d\" ] && echo \"$d $(cat $d/max_brightness)\"; break; done"]
        stdout: StdioCollector {
            onStreamFinished: {
                const [path, max] = text.trim().split(" ");
                if (!path) return;
                root.maximum = Number(max) || 1;
                root.device = `${path}/brightness`;
            }
        }
    }

    FileView {
        id: file
        path: root.device
        onLoaded: {
            const next = Number(text()) / root.maximum;
            const initial = root.level < 0;
            root.level = next;
            if (!initial) root.adjusted();
        }
    }

    IpcHandler {
        target: "brightness"
        function refresh(): void { file.reload(); }
    }
}
