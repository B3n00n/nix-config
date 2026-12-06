import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pam
import qs.config

Scope {
    id: root

    property string password
    property bool checking
    property bool unlocking
    property bool capsLock
    property string error
    readonly property bool busy: checking || unlocking
    readonly property color accent: unlocking ? Theme.green
        : checking ? Theme.yellow
        : error !== "" ? Theme.red
        : Theme.primary

    signal failed()
    signal unlocked()

    onPasswordChanged: {
        if (password === "") return;
        error = "";
        idleClear.restart();
    }

    function reset() {
        password = "";
        checking = false;
        unlocking = false;
        error = "";
        refreshCapsLock();
    }

    function refreshCapsLock() { capsProc.running = true; }

    function submit() {
        if (busy || password === "") return;
        checking = true;
        error = "";
        pam.start();
    }

    function fail(message) {
        checking = false;
        password = "";
        error = message;
        failed();
    }

    PamContext {
        id: pam

        config: "quickshell"

        onResponseRequiredChanged: {
            if (responseRequired) respond(root.password);
        }

        onCompleted: result => {
            if (result === PamResult.Success) {
                root.checking = false;
                root.unlocking = true;
                unlockDelay.restart();
            } else {
                root.fail(result === PamResult.MaxTries ? "Too many attempts" : "Wrong password");
            }
        }

        onError: root.fail("Authentication error")
    }

    Process {
        id: capsProc
        command: Programs.capsLockState
        stdout: StdioCollector {
            onStreamFinished: root.capsLock = /[1-9]/.test(text)
        }
    }

    Timer {
        id: idleClear
        interval: 30000
        onTriggered: if (!root.busy) root.password = ""
    }

    Timer {
        id: unlockDelay
        interval: 450
        onTriggered: root.unlocked()
    }
}
