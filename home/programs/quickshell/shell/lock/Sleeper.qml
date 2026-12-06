import QtQuick
import qs.config

AnimatedImage {
    id: root

    property bool hop
    property real offset
    property int scaleFactor: 3

    width: implicitWidth * scaleFactor
    height: implicitHeight * scaleFactor
    smooth: false

    onHopChanged: if (hop) jump.restart()

    transform: [
        Translate { y: root.offset; Behavior on y { NumberAnimation { duration: Style.gentle; easing.type: Easing.OutBack } } },
        Translate { id: lift }
    ]

    SequentialAnimation {
        id: jump
        NumberAnimation { target: lift; property: "y"; to: -36; duration: 180; easing.type: Easing.OutQuad }
        NumberAnimation { target: lift; property: "y"; to: 0; duration: 260; easing.type: Easing.OutBounce }
    }
}
