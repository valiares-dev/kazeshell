import Quickshell
import QtQuick 
import QtQuick.Layouts

// Divider
RowLayout {
  property string icon: "question"
  property string label: "NaN"
  property string titleColor: "#dcdcdc"
  Layout.fillWidth: true 
  spacing: 10

  Text {
    font.family: "Material Symbols Rounded"
    color: titleColor
    text: icon 
    font.pixelSize: 23
  }

  Text {
    font.family: "ZedMono Nerd Font"
    color: titleColor
    text: label 
    font.pixelSize: 18
  }

  Rectangle {
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignVCenter
    implicitHeight: 1
    color: "#3a3a3a"
  }
}
