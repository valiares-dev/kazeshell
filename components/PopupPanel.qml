import QtQuick
import QtQuick.Layouts
import Quickshell


PopupWindow {
  id: root 
  
  default property alias content: column.data 
  property int padding: 15
  property int spacing: 20
  property string panelColor: "#181818"
  property string borderColor: "#b6b6b8"

  implicitWidth: column.implicitWidth + padding * 2 // Will based the width on components 
  implicitHeight: column.implicitHeight + padding * 2 // will based on height on components inside 
  visible: false
  color: "transparent"
  grabFocus: true

  Rectangle {
    id: syspopupcontrol
    anchors.fill: parent
    color: root.panelColor 
    border.width: 1
    border.color: root.borderColor 

    ColumnLayout {
      id: column 
      anchors.centerIn: parent
      spacing: root.spacing 
    }
  }
} 
