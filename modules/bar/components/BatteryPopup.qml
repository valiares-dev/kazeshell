import Quickshell
import QtQuick 
import QtQuick.Layouts
import QtQuick.Controls.Basic
import Quickshell.Services.UPower
import qs.components 

PopupPanel {
  id: root
  // TODO: Add icons state when charging and discharging
  RowLayout {
    Text {
      font.family: "Material Symbols Rounded"
      font.pixelSize: 40
      color: "#787878"
      text: Battery.battIcon
    }

    ColumnLayout {

      // Battery Percebt 
      Text {
        font.pixelSize: 15
        font.family: "ZedMono Nerd Font"
        font.bold: true
        color: "#DCDCDC"
        text: Battery.onBat
      }

      // Battery State 
      Text {
        font.family: "ZedMono Nerd Font"
        color: "#DCDCDC"
        text: Battery.state
      }
    }
    Item { Layout.fillWidth: true }

    Text {
      font.family: "ZedMono Nerd Font"
      font.bold: true
      font.pixelSize: 40
      color: "#dcdcdc"
      text: Battery.percent + "%"
    }
  }

  Rectangle {
    implicitWidth: 400
    implicitHeight: 10
    color: "white"
  }

  GridLayout {
    columns: 2
    rows: 2
    rowSpacing: 10
    columnSpacing: 10

    RowLayout {
      spacing: 10
      Text {
        font.family: "ZedMono Nerd Font"
        color: "#787878"
        text: "Battery Size"
      }

      Item { Layout.fillWidth: true }

      Text {
        font.family: "ZedMono Nerd Font"
        color: "#DCDCDC"
        text: chargeSize.value
      }
    }

    RowLayout {
      spacing: 10
      Text {
        font.family: "ZedMono Nerd Font"
        color: "#787878"
        text: "Time to Full"
      }

      Item { Layout.fillWidth: true }

      Text {
        font.family: "ZedMono Nerd Font"
        color: "#DCDCDC"
        text: Battery.timetofull + " Minutes"
      }
    }
    RowLayout {
      spacing: 10
      Text {
        font.family: "ZedMono Nerd Font"
        color: "#787878"
        text: "Current Energy Size"
      }

      Item { Layout.fillWidth: true }

      Text {
        font.family: "ZedMono Nerd Font"
        color: "#DCDCDC"
        text: energysize.value
      }
    }

    RowLayout {
      spacing: 10
      Text {
        font.family: "ZedMono Nerd Font"
        color: "#787878"
        text: "Voltage"
      }

      Item { Layout.fillWidth: true }

      Text {
        font.family: "ZedMono Nerd Font"
        color: "#DCDCDC"
        text: voltage.value
      }
    }
  }

  RowLayout {
    spacing: 5

    Button {
      id: ecoprofilebtn
      Layout.fillWidth: true
      onClicked: Battery.changePowerProfile(PowerProfile.PowerSaver)

      contentItem: Text {
        id: ecoprofileicon 
        text: "Power Saver"
        font.family: "ZedMono Nerd Font"
        color: "#8fafbe"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: 15
      }

      background: Rectangle {
        id: ecoprofilecon 
        implicitWidth: ecoprofileicon.font.pixelSize + 15
        implicitHeight: 40
        opacity: enabled ? 1 : 0.3
        border.color: "#8fafbe"
        border.width: 1
        color: root.panelColor
      }
    }

    Button {
      id: balanceprofilebtn
      Layout.fillWidth: true
      onClicked: Battery.changePowerProfile(PowerProfile.Balanced)

      contentItem: Text {
        id: balanceprofileicon 
        text: "Balanced"
        font.family: "ZedMono Nerd Font"
        color: "#8fafbe"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: 15
      }

      background: Rectangle {
        id: balanceprofilecon  
        implicitWidth: balanceprofileicon.font.pixelSize + 15
        implicitHeight: 40
        opacity: enabled ? 1 : 0.3
        border.color: "#8fafbe"
        border.width: 1
        color: root.panelColor
      }
    }

    Button {
      enabled: Battery.hasPerformProf 
      id: performanceprofilebtn
      Layout.fillWidth: true
      onClicked: Battery.changePowerProfile(PowerProfile.Performance)

      contentItem: Text {
        id: performanceprofileicon 
        text: "Performance"
        font.family: "ZedMono Nerd Font"
        color: "#8fafbe"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: 15
      }

      background: Rectangle {
        id: performanceprofilecon  
        implicitWidth: performanceprofileicon.font.pixelSize + 15
        implicitHeight: 40
        opacity: enabled ? 1 : 0.3
        border.color: "#8fafbe"
        border.width: 1
        color: root.panelColor
      }
    }
  }

  // Poller and Cmd Execution
  Poller {
    id: energysize 
    run: root.visible 
    command: "upower -i $(upower -e | grep BAT) | awk '/energy:/ {print $2 \"Wh\"}'"
  }
  Poller {
    id: chargeSize
    run: root.visible
    command: "upower -i $(upower -e | grep BAT) | awk '/energy-full-design/ {print $2 \"Wh\"}'"
  }

  Poller {
    id: voltage
    run: root.visible 
    command: "upower -i $(upower -e | grep BAT) | awk '/voltage:/ {print $2 \"V\"}'"
  }
}

