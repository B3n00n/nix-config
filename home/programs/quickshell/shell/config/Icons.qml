pragma Singleton
import QtQuick
import Quickshell

Singleton {
    function g(codepoint) { return String.fromCodePoint(codepoint); }

    readonly property string volumeHigh: g(0xF057E)
    readonly property string volumeMid: g(0xF0580)
    readonly property string volumeLow: g(0xF057F)
    readonly property string volumeMute: g(0xF075F)
    readonly property string mic: g(0xF036C)
    readonly property string micOff: g(0xF036D)
    readonly property string speaker: g(0xF04C3)
    readonly property string headphones: g(0xF02CB)

    readonly property string bluetooth: g(0xF00AF)
    readonly property string bluetoothOn: g(0xF00B1)
    readonly property string bluetoothOff: g(0xF00B2)

    readonly property string wifiOff: g(0xF05AA)
    readonly property string ethernet: g(0xF0200)
    readonly property var wifiLevels: [g(0xF092F), g(0xF091F), g(0xF0922), g(0xF0925), g(0xF0928)]

    readonly property string cpu: g(0xF0EE0)
    readonly property string memory: g(0xF035B)
    readonly property string thermometer: g(0xF050F)

    readonly property var batteryLevels: [g(0xF008E), g(0xF007A), g(0xF007B), g(0xF007C), g(0xF007D),
        g(0xF007E), g(0xF007F), g(0xF0080), g(0xF0081), g(0xF0082), g(0xF0079)]
    readonly property string batteryCharging: g(0xF0084)
    readonly property string plugged: g(0xF06A5)
    readonly property string saver: g(0xF0F86)
    readonly property string balanced: g(0xF0F85)
    readonly property string performance: g(0xF04C5)

    readonly property string power: g(0xF0425)
    readonly property string restart: g(0xF0709)
    readonly property string sleep: g(0xF0904)
    readonly property string capsLock: g(0xF0632)
    readonly property string brightness: g(0xF00E0)

    readonly property string music: g(0xF0386)
    readonly property string play: g(0xF040A)
    readonly property string pause: g(0xF03E4)
    readonly property string next: g(0xF04AD)
    readonly property string prev: g(0xF04AE)

    readonly property string bell: g(0xF009A)
    readonly property string bellOff: g(0xF009B)
    readonly property string trash: g(0xF01B4)
    readonly property string close: g(0xF0156)

    readonly property string chevronLeft: g(0xF0141)
    readonly property string chevronRight: g(0xF0142)
    readonly property string check: g(0xF012C)
    readonly property string cog: g(0xF0493)
}
