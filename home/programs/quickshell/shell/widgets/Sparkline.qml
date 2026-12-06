import QtQuick
import qs.config

Canvas {
    id: root

    property var values: []
    property color accent: Theme.primary
    required property int capacity

    implicitWidth: Style.paneWidth
    implicitHeight: 64

    onValuesChanged: requestPaint()

    onPaint: {
        const ctx = getContext("2d");
        ctx.reset();
        if (values.length < 2) return;

        const step = width / (capacity - 1);
        const x0 = width - (values.length - 1) * step;
        const y = v => height - 2 - Math.max(0, Math.min(1, v)) * (height - 4);

        ctx.beginPath();
        ctx.moveTo(x0, height);
        values.forEach((v, i) => ctx.lineTo(x0 + i * step, y(v)));
        ctx.lineTo(width, height);
        ctx.closePath();
        const fill = ctx.createLinearGradient(0, 0, 0, height);
        fill.addColorStop(0, Theme.alpha(accent, 0.45));
        fill.addColorStop(1, Theme.alpha(accent, 0.02));
        ctx.fillStyle = fill;
        ctx.fill();

        ctx.beginPath();
        values.forEach((v, i) => i === 0 ? ctx.moveTo(x0, y(v)) : ctx.lineTo(x0 + i * step, y(v)));
        ctx.lineWidth = 2;
        ctx.lineJoin = "round";
        ctx.strokeStyle = accent;
        ctx.stroke();
    }

    Rectangle {
        anchors.fill: parent
        z: -1
        radius: Theme.radius
        color: Theme.alpha(Theme.surface0, Style.fill)
    }
}
