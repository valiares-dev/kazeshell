import Quickshell
import QtQuick
import Quickshell.Io
import QtQuick.Layouts
import qs.components
import qs.modules.popup.settings.components

Scope {
  id: root 

  // Example of using IpcHandler then connect with hyprland as keybind
  // target - this is what you have to call
  // function - void function where you have to call for certain action 
  // when calling to hyprland use qs ipc call controlPanel <function name> 
  IpcHandler {
    target: "controlPanel"
    function toggle(): void { loader.active = !loader.active }
  }

  LazyLoader {
    id: loader 
    
    FloatingWindow {
      title: "Control Panel" // add title to target at hypr 
      implicitWidth: 1500
      implicitHeight: 1100
      color: "transparent"

      // when closing you have to call in order to make the state close 
      onClosed: loader.active = false

      // Container
      Rectangle {
        id: container

        anchors.fill: parent
        radius: 8
        color: Colors.md3.surface_container_high
        border.color: Colors.md3.outline

        // extract from the sidebar so that main page can sync up which page are in 
        property int page: 0

        // Seperate the sidebar and main page 
        RowLayout {
          anchors.fill: parent
          anchors.margins: 6
          spacing: 4

          // Sidebar 
          Rectangle {
            Layout.preferredWidth: 300
            Layout.fillHeight: true // use only when fill the height 
            color: Colors.md3.surface_container_highest

            ColumnLayout {
              anchors.fill: parent
              anchors.margins: 6
              spacing: 4

              Repeater {
                // selection tabs or entries for the sidebar 
                model: PageIndex.item 

                Rectangle {
                  id: entry

                  required property var modelData // captures what inside of the model of Repeater 
                  required property int index // index of each model you are on 
                  Layout.fillWidth: true 
                  implicitHeight: 45
                  // changes the color of the entry
                  color: container.page === index ? Colors.md3.primary_container : mouse.containsMouse ? Colors.md3.surface_container_high : "transparent"
                  radius: 3

                  RowLayout {
                    spacing: 10
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent

                    Text {
                      Layout.leftMargin: 15
                      Layout.rightMargin: 15
                      anchors.verticalCenter: parent.verticalCenter
                      anchors.leftMargin: 12
                      font.family: "Material Symbols Rounded"
                      text: entry.modelData.icon 
                      font.pixelSize: 15
                      // colors will automatically changes the text based
                      // on active entry 
                      color: container.page === entry.index ? Colors.md3.on_primary_container : Colors.md3.on_surface_variant
                    }

                    Text {
                      anchors.verticalCenter: parent.verticalCenter
                      font.family: "Iosevka Mono Nerd Font"
                      text: entry.modelData.name // prints the index name 
                      // colors will automatically changes the text based
                      // on active entry 
                      color: container.page === entry.index ? Colors.md3.on_primary_container : Colors.md3.on_surface_variant
                    }
                  }
                  
                  // mousr point click event 
                  // changes the main page
                  MouseArea {
                    id: mouse

                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: container.page = entry.index 
                    cursorShape: Qt.PointingHandCursor
                  }
                }
              }
              
              // Fills up the empty space at the bottom
              Item { Layout.fillHeight: true } 
            }
          }

          // Main Page
          Rectangle {
            Layout.fillWidth: true 
            Layout.fillHeight: true
            color: Colors.md3.surface_container_high

            StackLayout {
              anchors.fill: parent
              anchors.margins: 12
              currentIndex: container.page

              Repeater {
                model: PageIndex.item

                Item {
                  id: pageentry
                  required property var modelData

                  Text { 
                    text: pageentry.modelData.name
                    color: Colors.md3.on_surface 
                  } 
                }
              }
            }
          }
        }
      }
    }
  }
}
