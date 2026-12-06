pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import qs.config

Singleton {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property PwNode source: Pipewire.defaultAudioSource
    readonly property real volume: sink?.audio?.volume ?? 0
    readonly property bool muted: sink?.audio?.muted ?? false
    readonly property real micVolume: source?.audio?.volume ?? 0
    readonly property bool micMuted: source?.audio?.muted ?? false
    readonly property var sinks: Pipewire.nodes.values.filter(n => n.isSink && !n.isStream && n.audio)
    readonly property string icon: iconFor(volume, muted)
    readonly property color accent: muted ? Theme.comment : Theme.lightCyan

    function iconFor(level, isMuted) {
        if (isMuted || level <= 0) return Icons.volumeMute;
        return level < 0.34 ? Icons.volumeLow : level < 0.67 ? Icons.volumeMid : Icons.volumeHigh;
    }

    function nodeName(node) { return node.description || node.nickname || node.name; }

    function nodeIcon(node) { return nodeName(node).toLowerCase().match(/head|buds|airpod/) ? Icons.headphones : Icons.speaker; }

    function setVolume(node, level) {
        if (node?.audio) node.audio.volume = Math.max(0, Math.min(1, level));
    }

    function toggleMute(node) {
        if (node?.audio) node.audio.muted = !node.audio.muted;
    }

    function step(delta) { setVolume(sink, volume + delta); }

    function makeDefault(node) { Pipewire.preferredDefaultAudioSink = node; }

    PwObjectTracker {
        objects: [root.sink, root.source]
    }
}
