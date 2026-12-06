pragma Singleton
import QtQuick
import Quickshell

Singleton {
    readonly property int barHeight: 38
    readonly property int pillHeight: 30
    readonly property int gap: 6
    readonly property int edge: 8

    readonly property int paneSpacing: 10
    readonly property int paneWidth: 300
    readonly property int panePadding: 18
    readonly property int popupOffset: 8

    readonly property int fontTiny: 10
    readonly property int fontSmall: 11
    readonly property int fontBody: 12
    readonly property int fontLabel: 13
    readonly property int fontTitle: 15
    readonly property int fontDisplay: 38
    readonly property int fontClock: 96

    readonly property int iconSmall: 14
    readonly property int iconMedium: 16
    readonly property int iconLarge: 22

    readonly property real fill: 0.6
    readonly property real tint: 0.15
    readonly property real highlight: 0.18
    readonly property real surfaceOpacity: 0.94

    readonly property int fast: 150
    readonly property int normal: 220
    readonly property int slow: 320
    readonly property int gentle: 600

    function percent(value) { return `${Math.round(value * 100)}%`; }
}
