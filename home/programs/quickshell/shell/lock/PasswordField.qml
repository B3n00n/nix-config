pragma ComponentBehavior: Bound
import QtQuick
import qs.config

Glass {
    id: root

    required property LockContext context

    readonly property string hint: context.unlocking ? "Welcome back ♡"
        : context.checking ? "Waking up…"
        : context.error !== "" ? context.error
        : "Type to wake"

    implicitWidth: 320
    implicitHeight: 50
    border.width: 2
    border.color: Theme.alpha(context.accent, input.text !== "" || context.error !== "" || context.checking ? 0.9 : 0.35)

    transform: Translate { id: shift }

    SequentialAnimation {
        id: shake
        NumberAnimation { target: shift; property: "x"; to: -12; duration: 50; easing.type: Easing.OutQuad }
        NumberAnimation { target: shift; property: "x"; to: 10; duration: 70; easing.type: Easing.InOutQuad }
        NumberAnimation { target: shift; property: "x"; to: -6; duration: 70; easing.type: Easing.InOutQuad }
        NumberAnimation { target: shift; property: "x"; to: 0; duration: 60; easing.type: Easing.OutQuad }
    }

    Connections {
        target: root.context
        function onFailed() { shake.restart(); }
        function onPasswordChanged() {
            if (input.text !== root.context.password) input.text = root.context.password;
        }
    }

    Timer {
        id: capsCheck
        interval: 60
        onTriggered: root.context.refreshCapsLock()
    }

    TextInput {
        id: input
        anchors.fill: parent
        opacity: 0
        focus: true
        readOnly: root.context.busy
        echoMode: TextInput.Password
        inputMethodHints: Qt.ImhSensitiveData | Qt.ImhNoPredictiveText

        onTextChanged: root.context.password = text
        onAccepted: root.context.submit()
        Keys.onPressed: capsCheck.restart()
        Keys.onEscapePressed: root.context.password = ""
    }

    Text {
        anchors.centerIn: parent
        text: root.hint
        color: root.context.error !== "" || root.context.unlocking || root.context.checking
            ? root.context.accent : Theme.alpha(Theme.foreground, 0.45)
        font.family: Theme.sans
        font.pixelSize: Style.fontLabel
        opacity: input.text === "" || root.context.checking ? 1 : 0

        Behavior on opacity { NumberAnimation { duration: Style.fast } }
        Behavior on color { ColorAnimation { duration: Style.normal } }
    }

    Row {
        anchors.centerIn: parent
        spacing: 7
        visible: !root.context.checking

        Repeater {
            model: Math.min(input.text.length, 18)

            Rectangle {
                width: 9
                height: 9
                radius: 4.5
                color: root.context.accent
                scale: 0

                Component.onCompleted: scale = 1

                Behavior on scale { NumberAnimation { duration: Style.fast; easing.type: Easing.OutBack } }
            }
        }
    }
}
