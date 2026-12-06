pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import qs.config

ColumnLayout {
    id: root

    required property date today
    property int offset
    readonly property date month: new Date(today.getFullYear(), today.getMonth() + offset, 1)
    readonly property var days: {
        const lead = month.getDay();
        return Array.from({ length: 42 }, (_, i) => {
            const d = new Date(month.getFullYear(), month.getMonth(), i - lead + 1);
            return {
                day: d.getDate(),
                inMonth: d.getMonth() === month.getMonth(),
                isToday: d.toDateString() === today.toDateString()
            };
        });
    }
    readonly property int cell: 38

    spacing: Style.gap

    RowLayout {
        Layout.fillWidth: true

        IconButton { icon: Icons.chevronLeft; size: 28; onClicked: root.offset-- }

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: Qt.formatDate(root.month, "MMMM yyyy")
            color: Theme.primary
            font.family: Theme.sans
            font.pixelSize: Style.fontLabel
            font.weight: Font.Bold

            MouseArea {
                anchors.fill: parent
                enabled: root.offset !== 0
                cursorShape: Qt.PointingHandCursor
                onClicked: root.offset = 0
            }
        }

        IconButton { icon: Icons.chevronRight; size: 28; onClicked: root.offset++ }
    }

    Grid {
        columns: 7
        columnSpacing: 2
        rowSpacing: 2

        Repeater {
            model: ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"]

            Text {
                required property string modelData
                width: root.cell
                horizontalAlignment: Text.AlignHCenter
                text: modelData
                color: Theme.blue
                font.family: Theme.sans
                font.pixelSize: Style.fontSmall
                font.weight: Font.Bold
            }
        }

        Repeater {
            model: root.days

            Rectangle {
                required property var modelData

                width: root.cell
                height: 32
                radius: Theme.radius
                color: modelData.isToday ? Theme.primary : day.containsMouse ? Theme.alpha(Theme.surface1, Style.fill) : "transparent"

                Text {
                    anchors.centerIn: parent
                    text: modelData.day
                    color: modelData.isToday ? Theme.background
                         : modelData.inMonth ? Theme.foreground : Theme.alpha(Theme.comment, 0.6)
                    font.family: Theme.sans
                    font.pixelSize: Style.fontBody
                    font.weight: modelData.isToday ? Font.Bold : Font.Normal
                }

                MouseArea {
                    id: day
                    anchors.fill: parent
                    hoverEnabled: true
                }
            }
        }
    }

    WheelHandler {
        onWheel: event => root.offset += event.angleDelta.y > 0 ? -1 : 1
    }
}
