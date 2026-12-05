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

    color: Colors.md3.background
    radius: 5
    implicitWidth: row.implicitWidth + 28
    implicitHeight: root.pillHeight
    border.color: Colors.md3.outline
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
            font.family: "Iosevka Mono Nerd Font"
            color: root.textColor
            text: root.textLabel
        }
    }
}
