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
            onClicked: controlpopup.visible = !controlpopup.visible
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

      // ControlPopup Stats Popup 
      PopupWindow {
        id: controlpopup
        anchor.window: bar
        anchor.rect.y: bar.height + 5
        implicitWidth: content.implicitWidth + 30 // Will based the width on components 
        implicitHeight: content.implicitHeight + 30 // will based on height on components inside 
        visible: false
        color: "transparent"
        grabFocus: true

        Rectangle {
          id: syspopupcontrol
          anchors.fill: parent
          color: "#181818"
          border.width: 1
          border.color: "#b6b6b8"

          ColumnLayout {
            id: content
            anchors.centerIn: parent
            spacing: 20

            // Header area (above the line)
            RowLayout {
              Layout.fillWidth: true // Fill up the empty space on width

              Text {
                Layout.alignment: Qt.AlignVCenter
                font.family: "DepartureMono Nerd Font"
                font.bold: true
                text:  `ボ Kaze`
                color: "#8fafbe"
                font.pixelSize: 15
              }

              Item { Layout.fillWidth: true } // Fill up the space with empty item

              Text {
                Layout.alignment: Qt.AlignVCenter
                font.family: "ZedMono Nerd Font"
                font.bold: true
                text:  Time.time
                color: "#dcdcdc"
                font.pixelSize: 15
              }
            }

            // Divider
            Rectangle {
              Layout.fillWidth: true
              implicitHeight: 1
              color: "#3a3a3a"
              anchors.topMargin: 10
              anchors.bottomMargin: 10
            }

            // Grid below the line
            GridLayout {
              id: layout
              columns: 2
              rows: 2
              columnSpacing: 10
              rowSpacing: 10

              // Memory Usage
              Stats {
                iconLabel: "memory"
                value: mem.value
                titleLabel: "Memory Usage"
              }
              // GPU Temps
              Stats {
                iconLabel: "thermometer"
                value: `${gpumem.value}`
                titleLabel: "GPU Temps"
              }

              // Uptime Stat
              Stats {
                iconLabel: "hourglass"
                value: uptime.value
                titleLabel: "Uptime"
              }

              // CPU Usage
              Stats {
                iconLabel: "developer_board"
                value: cpu.value
                titleLabel: "CPU Temps"
              }
            }
          }
        }
      }
    }
  }
  // Poller runs the command per interval and prints the value
  // This is useful when there monitoring, run certain commands that quickshell don't have.
  // Located at components/Poller.qml.
  Poller {
    id: mem
    command: "free -h | awk '/^Mem:/ {print $3 \"/\" $2}'"
  }

  Poller {
    id: whoami
    command: "whoami"
  }

  Poller {
    id: gpumem
    command: "nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader | awk -F',' '{print $1}'"
  }

  Poller {
    id: cpu 
    command: "sensors | grep \"k10temp\" -A 3 | awk 'FNR == 3 {print $2}'"
  }

  Poller {
    id: uptime
    command: "awk '{d=int($1/86400); h=int($1%86400/3600); m=int($1%3600/60); if (d>0) printf \"%dd %dh %dm\\n\", d, h, m; else printf \"%dh %dm\\n\", h, m}' /proc/uptime"
  }
}

