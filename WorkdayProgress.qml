import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Services.UI
import qs.Commons

PanelWindow {
    id: workdayProgress
    property var pluginApi: null

    property int screenIdx: pluginApi?.pluginSettings?.screenIndex ?? 0
    screen: Quickshell.screens.length > screenIdx ? Quickshell.screens[screenIdx] : Quickshell.screens[0]

    property string edge: pluginApi?.pluginSettings?.screenEdge ?? "right"
    anchors.right: edge === "right"
    anchors.left: edge === "left"
    anchors.top: true
    anchors.bottom: true

    implicitWidth: pluginApi?.pluginSettings?.barWidth ?? 64
    exclusiveZone: implicitWidth
    WlrLayershell.layer: WlrLayer.Bottom
    color: "transparent"

    readonly property int mTop: pluginApi?.pluginSettings?.marginTop ?? 0
    readonly property int mBottom: pluginApi?.pluginSettings?.marginBottom ?? 0
    readonly property int mSide: pluginApi?.pluginSettings?.marginSide ?? 0

    margins.top: mTop
    margins.bottom: mBottom
    margins.left: edge === "left" ? mSide : 0
    margins.right: edge === "right" ? mSide : 0

    property real progress: 0.0


    Timer {
        interval: 60000 // 1 minute
        running: true
        repeat: true
        triggeredOnStart: true

        onTriggered: {
            let now = new Date();
            // Pulling from Settings service; fallback to 9:00 - 17:00
            let settings = workdayProgress.pluginApi ? workdayProgress.pluginApi.pluginSettings : {};

            let startH = settings.startHour ?? 9;
            let startM = settings.startMinute ?? 0;
            let endH = settings.endHour ?? 17;
            let endM = settings.endMinute ?? 0;

            let start = new Date(now.getFullYear(), now.getMonth(), now.getDate(), startH, startM, 0).getTime();
            let end = new Date(now.getFullYear(), now.getMonth(), now.getDate(), endH, endM, 0).getTime();
            let current = now.getTime();

            if (current <= start) workdayProgress.progress = 0.0;
            else if (current >= end) workdayProgress.progress = 1.0;
            else workdayProgress.progress = (current - start) / (end - start);
        }
    }

    Rectangle {
        anchors.fill: parent
        anchors.margins: pluginApi?.pluginSettings?.outerMarginThickness ?? 2

        color: Color.surface || "#1E1E1E"
        radius: Style.radiusL || 16
        border.color: Color.border || "#333333"
        border.width: pluginApi?.pluginSettings?.borderThickness ?? 2

        Rectangle {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: pluginApi?.pluginSettings?.innerMarginThickness ?? 4

            height: (parent.height - 8) * workdayProgress.progress
            radius: Math.max(0, Style.radiusL - 4)
            color: Qt.hsla((1.0 - workdayProgress.progress) * 0.33, 0.85, 0.60, 1.0)

            Behavior on height {
                NumberAnimation {
                    duration: 600
                    easing.type: Easing.OutQuint
                }
            }
        }
    }
}
