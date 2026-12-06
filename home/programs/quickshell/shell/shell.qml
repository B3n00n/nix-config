import QtQuick
import Quickshell
import qs.bar
import qs.lock
import qs.overlays

ShellRoot {
    Variants {
        model: Quickshell.screens

        Bar {}
    }

    Lock {}
    Osd {}
    Toasts {}
}
