import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.config

PanelWindow {
    id: bar

    required property ShellScreen modelData

    screen: modelData
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: Style.barHeight
    color: Theme.alpha(Theme.background, Style.surfaceOpacity)
    WlrLayershell.namespace: "quickshell:bar"

    component Section: RowLayout {
        spacing: Style.gap
    }

    Section {
        anchors.left: parent.left
        anchors.leftMargin: Style.edge
        anchors.verticalCenter: parent.verticalCenter

        WorkspacesModule { screen: bar.screen }
        MediaModule {}
    }

    Section {
        anchors.centerIn: parent

        ClockModule {}
    }

    Section {
        anchors.right: parent.right
        anchors.rightMargin: Style.edge
        anchors.verticalCenter: parent.verticalCenter

        TrayModule {}
        AudioModule {}
        BluetoothModule {}
        NetworkModule {}
        CpuModule {}
        MemoryModule {}
        BatteryModule {}
        PowerModule {}
    }
}
