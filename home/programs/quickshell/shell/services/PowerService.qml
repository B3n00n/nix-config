pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import qs.config

Singleton {
    id: root

    readonly property UPowerDevice device: UPower.displayDevice
    readonly property bool present: device.isLaptopBattery
    readonly property real level: device.percentage
    readonly property bool charging: device.state === UPowerDeviceState.Charging
    readonly property bool full: device.state === UPowerDeviceState.FullyCharged
        || device.state === UPowerDeviceState.PendingCharge
    readonly property bool onBattery: UPower.onBattery
    readonly property bool low: level <= 0.15
    readonly property bool critical: low && !charging && onBattery

    readonly property string icon: charging ? Icons.batteryCharging
        : !onBattery && full ? Icons.plugged
        : Icons.batteryLevels[Math.round(level * 10)]
    readonly property string status: charging
        ? join("Charging", duration(device.timeToFull), "until full")
        : full ? "Fully charged"
        : !onBattery ? "Plugged in"
        : join("On battery", duration(device.timeToEmpty), "remaining")
    readonly property string health: device.healthSupported ? `${Math.round(device.healthPercentage)}%` : ""

    readonly property var profiles: [
        { profile: PowerProfile.PowerSaver, icon: Icons.saver, name: "Saver" },
        { profile: PowerProfile.Balanced, icon: Icons.balanced, name: "Balanced" },
        { profile: PowerProfile.Performance, icon: Icons.performance, name: "Turbo" }
    ].filter(p => p.profile !== PowerProfile.Performance || PowerProfiles.hasPerformanceProfile)
    readonly property int profile: PowerProfiles.profile

    function setProfile(profile) { PowerProfiles.profile = profile; }

    function duration(seconds) {
        if (!seconds || seconds <= 0) return "";
        const h = Math.floor(seconds / 3600), m = Math.round((seconds % 3600) / 60);
        return h > 0 ? `${h}h ${m}m` : `${m}m`;
    }

    function join(fallback, time, suffix) { return time ? `${time} ${suffix}` : fallback; }
}
