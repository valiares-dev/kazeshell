import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.Controls
import qs.modules.bar.components
import qs.components
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Networking
import Quickshell.Bluetooth

Scope {
  // no more time object

  Variants {
    model: Quickshell.screens

    PanelWindow {
      id: bar
      
      readonly property PwNode sink: Pipewire.defaultAudioSink // this is the audio = sink 
      readonly property PwNode source: Pipewire.defaultAudioSource // this is the mic = source 
      required property var modelData
      property int pillHeight: 40
      property var monitor: Hyprland.monitorFor(modelData)
      property bool iconPopup: false
      screen: modelData // carry the current model of the monitor

      color: 'transparent'
      
      // margins in quickshell 
      margins {
        top: 7
        right: 15
        left: 15
      }
      
      // anchors on quickshell 
      anchors {
        top: true
        left: true
        right: true
      }

      implicitHeight: bar.pillHeight

      PwObjectTracker {
        objects: [ sink, source ]
      }
        
      RowLayout {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: 5

        // IconPanel
        Rectangle {
          id: icon
          color: Colors.md3.background
          implicitWidth: bar.implicitHeight
          implicitHeight: bar.implicitHeight
          border.color: "#b6b6b8"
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

          MouseArea {
            anchors.fill: parent
            onClicked: controlLoader.active = !controlLoader.active
          }
        }

        // Workspaces 
        Rectangle {
          id: wsContainer
          color: Colors.md3.background
          implicitWidth: ws.implicitWidth + 28
          implicitHeight: bar.implicitHeight
          border.color: "#b6b6b8"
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
              model: Math.max(4, ...Hyprland.workspaces.values.map(w => w.id))

              Rectangle {
                required property int index
                implicitHeight: wsContainer.implicitHeight / 4
                implicitWidth: 30
                radius: 3
                color: Hyprland.focusedWorkspace?.id === index + 1 ? '#e4e5f0' : '#73757f'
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


          MouseArea {
            anchors.fill: parent
            onClicked: datetimeLoader.active = !datetimeLoader.active 
          }
        }  
      } 

      RowLayout {
        id: rightRow
        anchors.right: parent.right // get the value of the parent
        anchors.verticalCenter: parent.verticalCenter // get the value of the parent
        spacing:5

        // Wifi Module
        Pill {
          id: wifimodule

          iconLabel: Wifi?.wifiIcon ? "wifi" : "wifi_off"
          textLabel: Wifi.network?.name
          pillHeight: bar.implicitHeight

          MouseArea {
            anchors.fill: parent 
            onClicked: wifiLoader.active = !wifiLoader.active 
          }
        }

        Pill {
          id: btModule 

          textVisible: false
          iconLabel: Bt.btIcon
          pillHeight: bar.implicitHeight
          
          MouseArea {
            anchors.fill: parent
            onClicked: btLoader.active = !btLoader.active  
          }
        }
        // Bluetooth Module 
        // Battery Module
        Pill {
          id: battModule 

          iconLabel: Battery.battIcon
          textLabel: Battery.percent + "%"
          pillHeight: bar.implicitHeight

          MouseArea {
            anchors.fill: parent 
            onClicked: batLoader.active = !batLoader.active 
          }
        }
      }
      
      LazyLoader {
        id: controlLoader

        ControlPopup {
          visible: true
          onVisibleChanged: if (!visible) controlLoader.active = false        
          anchor.window: bar
          anchor.rect.y: bar.height + 5
          sink: bar.sink
          source: bar.source
        }     
      }

      // TODO: Create an Date Time UI inside of DateTimePopup
      LazyLoader {
        id: datetimeLoader

        DateTimePopup {
          id: datetimepopup 
          visible: true 
          onVisibleChanged: if (!visible) datetimeLoader.active = false
          anchor.window: bar
          anchor.rect.y: bar.height + 5 
          anchor.rect.x: (bar.width - datetimepopup.implicitWidth) / 2
        }
      }

      // TODO: Add Wifi Settings like disconnect, see password, and forget
      LazyLoader {
        id: wifiLoader

        WifiPopup {
          id: wifipopup
          visible: true 
          onVisibleChanged: if (!visible) wifiLoader.active = false 
          anchor.window: bar
          anchor.rect.x: bar.width - wifipopup.implicitWidth
          anchor.rect.y: bar.height + 5
        }
      }

      // TODO: Add Bluetooth Layouts
      LazyLoader {
        id: btLoader 

        BluetoothPopup {
          id: btpopup 
          visible: true 
          onVisibleChanged: if (!visible) btLoader.active = false
          anchor.window: bar 
          anchor.rect.x:  bar.width - btpopup.implicitWidth
          anchor.rect.y: bar.height + 5 
        }
      }

      // TODO: Add Battery UI  
      LazyLoader {
        id: batLoader 

        BatteryPopup {
          id: batpopup 
          visible: true 
          onVisibleChanged: if (!visible) batLoader.active = false 
          anchor.window: bar 
          anchor.rect.x: bar.width - batpopup.implicitWidth
          anchor.rect.y: bar.height + 5 
        }
      }
      // end popup window 
    }
  }
}

