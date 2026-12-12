import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic 
import qs.components

GridLayout {
  rows: 3 
  columns: 3 
  columnSpacing: 10
  rowSpacing: 10

  Button {
    id: shutdownbtn
    Layout.fillWidth: true
    onClicked: shutdownfun.run()

    contentItem: Text {
      id: shdconicon 
      text: "power_settings_new"
      font.family: "Material Symbols Rounded"
      color: "#3c3c3b"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 25
    }

    background: Rectangle {
      id: shdcon  
      implicitWidth: shdconicon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      color: "#8fafbe"
      radius: 2
    }

    CmdExec {
      id: shutdownfun 
      command: "systemctl poweroff"
    }
  }

  Button {
    id: restartbtn
    Layout.fillWidth: true
    onClicked: restartfun.run()

    contentItem: Text {
      id: rsticon 
      text: "restart_alt"
      font.family: "Material Symbols Rounded"
      color: "#3c3c3b"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 25
    }

    background: Rectangle {
      id: rstcon  
      implicitWidth: rsticon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      color: "#8fafbe"
      radius: 2
    }

    CmdExec {
      id: restartfun 
      command: "systemctl reboot"
    }
  }

  Button {
    id: logoutbtn
    Layout.fillWidth: true 
    onClicked: logoutfun.run()
      
    contentItem: Text {
      id: lgticon 
      text: "logout"
      font.family: "Material Symbols Rounded"
      color: "#3c3c3b"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 25
    }

    background: Rectangle {
      id: lgtcon  
      implicitWidth: lgticon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      color: "#8fafbe"
      radius: 2
    }

    CmdExec { 
      id: logoutfun 
      command: "hyprctl dispatch 'hl.dsp.exit()'"
    }
  }

  Button {
    id: sleepbtn
    Layout.fillWidth: true 
    onClicked: sleepfun.run()

    contentItem: Text {
      id: slpicon  
      text: "bedtime"
      font.family: "Material Symbols Rounded"
      color: "#8fafbe"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 25
    }

    background: Rectangle {
      id: slpcon  
      implicitWidth: slpicon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      color: "#3c3c3b"
      border.color: "#8fafbe"
      radius: 2
    }

    CmdExec {
      id: sleepfun 
      command: "systemctl suspend"
    }
  }

  Button {
    id: hibernatebtn
    Layout.fillWidth: true 
    onClicked: hibernatefun.run()

    contentItem: Text {
      id: hbnticon 
      text: "bed"
      font.family: "Material Symbols Rounded"
      color: "#8fafbe"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 25
    }

    background: Rectangle {
      id: hbntcon  
      implicitWidth: hbnticon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      color: "#3c3c3b"
      border.color: "#8fafbe"
      radius: 2
    }

    CmdExec {
      id: hibernatefun 
      command: "systemctl hibernate"
    }
  }

  Button {
    id: suspendbtn
    Layout.fillWidth: true 
    onClicked: suspendfun.run()

    contentItem: Text {
      id: spdicon 
      text: "pause"
      font.family: "Material Symbols Rounded"
      color: "#8fafbe"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 25
    }

    background: Rectangle {
      id: spdcon  
      implicitWidth: spdicon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      color: "#3c3c3b"
      border.color: "#8fafbe"
      border.width: 1 
      radius: 2
    }

    CmdExec {
      id: suspendfun 
      command: "systemctl suspend"
    }
  }
}

