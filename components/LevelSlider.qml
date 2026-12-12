import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ColumnLayout {
  id: root
  property string label
  property real value: 0
  property string valueText: Math.round(value * 100) + "%"
  signal moved(real value)
  Layout.fillWidth: true
  spacing: 10

  Text {
    color: "#dcdcdc"
    text: root.label
    font.family: "ZedMono Nerd Font"
    font.pixelSize: 14
  }

  RowLayout {
    spacing: 15
    Layout.fillWidth: true

    Slider {
      id: slider
      Layout.fillWidth: true
      padding: 0
      from: 0
      to: 1
      onMoved: root.moved(value)

      Binding {
        target: slider
        property: "value"
        value: root.value
        when: !slider.pressed
      }

      background: Rectangle {
        y: (slider.height - height) / 2
        implicitWidth: 200
        implicitHeight: 10
        width: slider.availableWidth
        color: "#4f6b7a"
        radius: 10
        Rectangle {
          width: slider.visualPosition * parent.width
          height: parent.height
          color: "#8fafbe"
          radius: 10
        }
      }

      handle: Rectangle {
        x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
        y: slider.topPadding + slider.availableHeight / 2 - height / 2
        implicitWidth: 20
        implicitHeight: 20
        radius: 2
        color: "#dcdcdc"
      }
    }

    Text {
      color: "#dcdcdc"
      text: root.valueText
    }
  }
}
