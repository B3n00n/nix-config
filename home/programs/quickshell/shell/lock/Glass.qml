import QtQuick
import qs.config

Rectangle {
    readonly property color baseColor: Theme.alpha(Theme.surface0, 0.55)
    readonly property color baseBorder: Theme.alpha(Theme.foreground, 0.08)

    radius: height / 2
    color: baseColor
    border.color: baseBorder

    Behavior on color { ColorAnimation { duration: Style.fast } }
    Behavior on border.color { ColorAnimation { duration: Style.normal } }
}
