import Quickshell
import QtQuick
import QtQuick.Layouts


Rectangle {
  id: memcontainer
  // Layout.fillWidth: true 
  // Layout.fillHeight: true
  implicitWidth: 200
  implicitHeight: 75
  color: "#242524"
  // TODO: Experiment with gradient later 
  // gradient: Gradient {
  //   orientation: Gradient.Horizontal
  //   GradientStop { position: 0.5; color: "#242524" }
  //   GradientStop { position: 1.0; color: "#40ffffff" }
  // }

  property string value: "Unknown"
  property string iconLabel: "question_mark"
  property string titleLabel: "Unknown"

  Rectangle {
    anchors.left: parent.left
    anchors.top: parent.top 
    anchors.bottom: parent.bottom
    implicitWidth: 8
    color: "#8fafbe"
  }

  RowLayout {
    id: memlayout  
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left 
    anchors.leftMargin: 20
    spacing: 50

    Rectangle {
      Layout.rightMargin: 10 
      implicitWidth: memicon.font.pixelSize + 10   
      implicitHeight: memicon.font.pixelSize + 10
      color: "#3C3C3B"
      radius: implicitWidth / 2

      Text {
        anchors.centerIn: parent
        id: memicon 
        font.family: "Material Symbols Rounded"
        color: "#e3e3e3"
        text: iconLabel 
        font.pixelSize: 25
      }
    }
    
    ColumnLayout {
      id: memvaluedesc
      Layout.alignment: Qt.AlignVCenter
      anchors.centerIn: parent

      Text {
        font.family: "ZedMono Nerd Font"
        color: "#e3e3e3"
        font.bold: true
        font.pixelSize: 17
        text: value
      }
      Text {
        font.family: "ZedMono Nerd Font"
        color: "gray"
        font.bold: true
        font.pixelSize: 11
        text: titleLabel
      }
    }
  }
}
