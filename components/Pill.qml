import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    property bool iconVisible: true
    property color iconColor: Colors.md3.on_surface_variant
    property string iconLabel
    property bool textVisible: true
    property color textColor: "#e4e5f0"
    property string textLabel
    property int pillHeight: 0

    color: "#1c1c1c"
    radius: 0
    implicitWidth: row.implicitWidth + 28
    implicitHeight: root.pillHeight
    border.color: "#b6b6b8"
    border.width: 1

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 10

        Text {
            visible: root.iconVisible
            font.family: "Material Symbols Rounded"
            color: root.iconColor
            text: root.iconLabel
            font.pixelSize: 16
        }

        Text {
          visible: root.textVisible
            font.family: "ZedMono Nerd Font"
            color: root.textColor
            text: root.textLabel
            font.pixelSize: 13
        }
    }
}
