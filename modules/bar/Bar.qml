import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.modules.bar.components
import qs.components
import Quickshell.Hyprland

Scope {
  // no more time object

  Variants {
    model: Quickshell.screens

    PanelWindow {
      id: bar

      required property var modelData
      property int pillHeight: 40
      property var monitor: Hyprland.monitorFor(modelData)
      screen: modelData

      color: 'transparent'

      margins {
        top: 7
        right: 15
        left: 15
      }

      anchors {
        top: true
        left: true
        right: true
      }

      implicitHeight: bar.pillHeight
        
      RowLayout {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: 5

        // IconPanel
        Rectangle {
          color: Colors.md3.background
          radius: 5
          implicitWidth: bar.implicitHeight
          implicitHeight: bar.implicitHeight
          border.color: Colors.md3.outline
          border.width: 1

          Image {
            id: iconPanel
            anchors.centerIn: parent
            width: 14
            height: 16
            sourceSize.width: 40
            sourceSize.height: 40
            fillMode: Image.PreserveAspectFit
            source: "Kanji.svg"
          }
        }

        // Workspaces 
        Rectangle {
          id: wsContainer
          color: Colors.md3.background
          radius: 5              
          implicitWidth: ws.implicitWidth + 28
          implicitHeight: bar.implicitHeight
          border.color: Colors.md3.outline
          border.width: 1

          Behavior on implicitWidth {
            NumberAnimation { 
              duration: 250
              easing.type: Easing.OutQuad 
            }
          }

          RowLayout {
            id: ws
            anchors.centerIn: parent
            spacing: 5

            Repeater {
              model: Hyprland.workspaces

              Rectangle {
                visible: modelData.id > 0
                implicitHeight: wsContainer.implicitHeight / 4
                implicitWidth: 30
                radius: 3
                color: modelData.focused ? '#e4e5f0' : '#73757f'
              }
            }
          }
        }
      }   

      RowLayout {
        anchors.centerIn: parent
        anchors.verticalCenter: parent.verticalCenter
        spacing: 5

        // Time Module
        Pill {
          iconLabel: "calendar_today"
          textLabel: Time.time
          pillHeight: bar.implicitHeight
        }  
      } 

      RowLayout {
        anchors.right: parent.right // get the value of the parent
        anchors.verticalCenter: parent.verticalCenter // get the value of the parent
        spacing:5

        // Wifi Module
        Pill {
          id: wifimodule

          iconLabel: Wifi?.wifiIcon ? "wifi" : "wifi_off"
          textLabel: Wifi.network?.name
          pillHeight: bar.implicitHeight
        }

        Pill {
          id: btModule 

          textVisible: false
          iconLabel: Bt.btIcon
          pillHeight: bar.implicitHeight
        }
        // Bluetooth Module 
        // Battery Module
        Pill {
          id: battModule 

          iconLabel: Battery.battIcon
          textLabel: Battery.percent + "%"
          pillHeight: bar.implicitHeight
        }
      }
    }
  }
}
