import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.Widgets
import qs.Services.UI
import qs.Commons

ColumnLayout {
    id: root
    spacing: Style.marginM

    property var pluginApi: null
    property int editStartH: pluginApi?.pluginSettings?.startHour ?? 9
    property int editStartM: pluginApi?.pluginSettings?.startMinute ?? 0
    property int editEndH: pluginApi?.pluginSettings?.endHour ?? 17
    property int editEndM: pluginApi?.pluginSettings?.endMinute ?? 0
    property int editBarWidth: pluginApi?.pluginSettings?.barWidth ?? 64
    property int editBorderThickness: pluginApi?.pluginSettings?.borderThickness ?? 2
    property int editInnerMarginThickness: pluginApi?.pluginSettings?.InnerMarginThickness ?? 4
    property int editOuterMarginThickness: pluginApi?.pluginSettings?.OuterMarginThickness ?? 2
    property int editMarginTop: 0
    property int editMarginBottom: 0
    property int editMarginSide: 0
    property int editScreenIndex: 0
    property string editScreenEdge: "right"

    onPluginApiChanged: {
        if (pluginApi && pluginApi.pluginSettings) {
            editStartH = pluginApi?.pluginSettings?.startHour ?? 9
            editStartM = pluginApi?.pluginSettings?.startMinute ?? 0
            editEndH = pluginApi?.pluginSettings?.endHour ?? 17
            editEndM = pluginApi?.pluginSettings?.endMinute ?? 0
            editBarWidth = pluginApi?.pluginSettings?.barWidth ?? 64
            editBorderThickness = pluginApi?.pluginSettings?.borderThickness ?? 2
            editInnerMarginThickness = pluginApi?.pluginSettings?.InnerMarginThickness ?? 4
            editOuterMarginThickness = pluginApi?.pluginSettings?.OuterMarginThickness ?? 2
            editMarginTop = pluginApi.pluginSettings.marginTop ?? 0;
            editMarginBottom = pluginApi.pluginSettings.marginBottom ?? 0;
            editMarginSide = pluginApi.pluginSettings.marginSide ?? 0;
            editScreenIndex = pluginApi.pluginSettings.screenIndex ?? 0;
            editScreenEdge = pluginApi.pluginSettings.screenEdge ?? "right";
        }
    }

    NText {
        text: "Workday Configuration"
        font.pixelSize: Style.fontSizeL
        font.bold: true
    }

    RowLayout {
        NText { text: "Start Hour (Hour/Min):"; Layout.fillWidth: true }
        NSpinBox {
            from: 0; to: 23
            value: root.editStartH
            onValueChanged: root.editStartH = value
        }
        NSpinBox {
            from: 0; to: 59
            value: root.editStartM
            onValueChanged: root.editStartM = value
        }
    }

    RowLayout {
        NText { text: "End Time (Hour/Min):"; Layout.fillWidth: true }
        NSpinBox {
            from: 0; to: 23
            value: root.editEndH
            onValueChanged: root.editEndH = value
        }
        NSpinBox {
            from: 0; to: 59
            value: root.editEndM
            onValueChanged: root.editEndM = value
        }
    }

    Rectangle { Layout.fillWidth: true; height: 1; color: Color.border || "#333333"; Layout.margins: 8 }
    NText {
        text: "Position Configuration"
        font.pixelSize: Style.fontSizeL
        font.bold: true
    }

    RowLayout {
        NText { text: "Screen Index (0 is Primary):"; Layout.fillWidth: true }
        NSpinBox {
            from: 0; to: 10;
            value: root.editScreenIndex;
            onValueChanged: root.editScreenIndex = value;
        }
    }

    RowLayout {
        NText { text: "Screen Edge:"; Layout.fillWidth: true }
        Rectangle {
            id: segmentContainer
            Layout.preferredWidth: 160
            Layout.preferredHeight: 32
            color: Color.surface || "#1E1E1E"
            radius: Style.radiusS || 6
            border.color: Color.border || "#333333"
            border.width: 1

            RowLayout {
                anchors.fill: parent
                spacing: 0

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: root.editScreenEdge === "left" ? (Color.primary || "#4A90E2") : "transparent"
                    radius: segmentContainer.radius
                    NText {
                        anchors.centerIn: parent;
                        text: "Left";
                        color: root.editScreenEdge === "left" ? "#FFFFFF" : (Color.text || "#AAAAAA")
                    }
                    MouseArea { anchors.fill: parent; onClicked: root.editScreenEdge = "left" }
                }
                Rectangle {
                    width: 1
                    Layout.fillHeight: true
                    color: Color.border || "#333333"
                }
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: root.editScreenEdge === "right" ? (Color.primary || "#4A90E2") : "transparent"
                    radius: segmentContainer.radius
                    NText {
                        anchors.centerIn: parent;
                        text: "Right";
                        color: root.editScreenEdge === "right" ? "#FFFFFF" : (Color.text || "#AAAAAA")
                    }
                    MouseArea { anchors.fill: parent; onClicked: root.editScreenEdge = "right" }
                }
            }
        }
    }

    Rectangle { Layout.fillWidth: true; height: 1; color: Color.border || "#333333"; Layout.margins: 8 }

    NText {
        text: "Bar Configuration"
        font.pixelSize: Style.fontSizeL
        font.bold: true
    }
    RowLayout {
        NText { text: "Bar Width (px):"; Layout.fillWidth: true  }
        NSpinBox {
            from: 0; to: 720
            value: root.editBarWidth
            onValueChanged: root.editBarWidth = value
        }
    }
    RowLayout {
        NText { text: "Border Thickness (px):"; Layout.fillWidth: true  }
        NSpinBox {
            from: 0; to: 720
            value: root.editBorderThickness
            onValueChanged: root.editBorderThickness = value
        }
    }
    RowLayout {
        NText { text: "Inner Margin (px):"; Layout.fillWidth: true  }
        NSpinBox {
            from: 0; to: 720
            value: root.editInnerMarginThickness
            onValueChanged: root.editInnerMarginThickness = value
        }
    }
    RowLayout {
        NText { text: "Outer Margin (px):"; Layout.fillWidth: true  }
        NSpinBox {
            from: 0; to: 720
            value: root.editOuterMarginThickness
            onValueChanged: root.editOuterMarginThickness = value
        }
    }

    Rectangle { Layout.fillWidth: true; height: 1; color: Color.border || "#333333"; Layout.margins: 8 }
    NText {
        text: "Window Placement Margins";
        font.pixelSize: Style.fontSizeL;
        font.bold: true;
    }

    RowLayout {
        NText { text: "Top Margin (px):"; Layout.fillWidth: true }
        NSpinBox {
            from: 0; to: 200;
            value: root.editMarginTop;
            onValueChanged: root.editMarginTop = value;
        }
    }
    RowLayout {
        NText { text: "Bottom Margin (px):"; Layout.fillWidth: true }
        NSpinBox {
            from: 0; to: 200;
            value: root.editMarginBottom;
            onValueChanged: root.editMarginBottom = value;
        }
    }
    RowLayout {
        NText { text: "Side Margin (px):"; Layout.fillWidth: true }
        NSpinBox {
            from: 0; to: 100;
            value: root.editMarginSide;
            onValueChanged: root.editMarginSide = value;
        }
    }

    function saveSettings() {
        if (!pluginApi) return;

        pluginApi.pluginSettings.startHour = root.editStartH;
        pluginApi.pluginSettings.startMinute = root.editStartM;
        pluginApi.pluginSettings.endHour = root.editEndH;
        pluginApi.pluginSettings.endMinute = root.editEndM;
        pluginApi.pluginSettings.barWidth = root.editBarWidth;
        pluginApi.pluginSettings.borderThickness = root.editBorderThickness;
        pluginApi.pluginSettings.innerMarginThickness = root.editInnerMarginThickness;
        pluginApi.pluginSettings.outerMarginThickness = root.editOuterMarginThickness;
        pluginApi.pluginSettings.marginTop = root.editMarginTop;
        pluginApi.pluginSettings.marginBottom = root.editMarginBottom;
        pluginApi.pluginSettings.marginSide = root.editMarginSide;
        pluginApi.pluginSettings.screenIndex = root.editScreenIndex;
        pluginApi.pluginSettings.screenEdge = root.editScreenEdge;
        pluginApi.saveSettings();
    }
}
