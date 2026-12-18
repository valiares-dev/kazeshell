import Quickshell
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick 
import Quickshell.Networking
import qs.components

PopupPanel {
  id: root

  onVisibleChanged: {
    if (Wifi.wifiAccessPoint)
      Wifi.wifiAccessPoint.scannerEnabled = visible
    }


  SectionHeader { icon: "build"; label: "DNS Server" }

  RowLayout {
    spacing: 10

    Button {
      id: nodnsbtn
      Layout.fillWidth: true
      // onClicked: shutdownfun.run()

      contentItem: Text {
        id: nodnsicon 
        text: "None"
        font.family: "ZedMono Nerd Font"
        color: "#8fafbe"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: 15
      }

      background: Rectangle {
        id: nodnscon  
        implicitWidth: nodnsicon.font.pixelSize + 15
        implicitHeight: 40
        opacity: enabled ? 1 : 0.3
        border.color: "#8fafbe"
        border.width: 1
        color: root.panelColor 
        radius: 2
    
      }
    }
    Button {
      id: googlecon
      Layout.fillWidth: true
      // onClicked: shutdownfun.run()

      contentItem: Text {
        id: googleconicon 
        text: "Google"
        font.family: "ZedMono Nerd Font"
        color: "#8fafbe"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: 15
      }

      background: Rectangle {
        id: gglcon  
        implicitWidth: googleconicon.font.pixelSize + 15
        implicitHeight: 40
        opacity: enabled ? 1 : 0.3
        border.color: "#8fafbe"
        border.width: 1
        color: root.panelColor 
        radius: 2
    
      }
    }
    Button {
      id: cloudflarecon
      Layout.fillWidth: true
      // onClicked: shutdownfun.run()

      contentItem: Text {
        id: clfconicon 
        text: "Cloudflare"
        font.family: "ZedMono Nerd Font"
        color: "#8fafbe"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: 15
      }

      background: Rectangle {
        id: clfcon  
        implicitHeight: 40
        opacity: enabled ? 1 : 0.3
        border.color: "#8fafbe"
        border.width: 1
        color: root.panelColor 
        radius: 2 
      }
    }
  }

  SectionHeader { icon: "router"; label: "Wi-Fi Connection" }

  ListView {
    id: list

    property int maxRows: 7         
    property int rowHeight: 20       
    property int rowSpacing: 15

    Layout.preferredWidth: 400
    Layout.preferredHeight: Math.min(contentHeight, maxRows * (rowHeight + rowSpacing) - rowSpacing)
    spacing: 15
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    model: Wifi.wifiAccessPoint ? Wifi.wifiAccessPoint.networks : null

    delegate: Item {
      id: accessPoint
      required property var modelData
      width: list.width
      height: content.implicitHeight

      ColumnLayout {
        id: content 
        anchors.left: parent.left 
        anchors.right: parent.right
        spacing: 10

        RowLayout {
          Layout.fillWidth: true
          spacing: 10

          Text {
            font.family: "Material Symbols Rounded"
            font.pixelSize: 13
            text: "wifi"
            color: "#dcdcdc"
          }

          Text {
            Layout.fillWidth: true
            font.family: "ZedMono Nerd Font"
            font.pixelSize: 13
            text: modelData.name
            color: "#dcdcdc"
            elide: Text.ElideRight
          }
          // TODO: Add State Badge for the connection whether it was saved, secured, connected
          Text {
            anchors.right: parent.right 
            text: "Hotdog"
            color: "#dcdcdc"
            font.family: "ZedMono Nerd Font"
          }
           
          //Mouse Event when click
          MouseArea {
            anchors.fill: parent // Not a Layout but an Item 
            onClicked: {
              if (accessPoint.modelData.conected) {
                // disconnect to the wifi 
                accessPoint.modelData.disconnect()
              } else if (accessPoint.modelData.known) {
                // connect to the wifi
                accessPoint.modelData.connect()
              } else {
                // Make the password propmt shows 
                askpsk.visible = !askpsk.visible
                // WHen click to unknown wifi it should automatically shows the focus
                if (askPskInput.visible) askPskInput.forceActiveFocus()
              }
            }
          }
        }
        
        // password input 
        Rectangle {
          id: askpsk
          Layout.fillWidth: true 
          implicitHeight: askPskInput.implicitHeight + 20
          color: root.panelColor
          border.color: root.borderColor
          visible: false

          TextInput {
            id: askPskInput
            anchors.fill: parent
            anchors.leftMargin: 5
            anchors.rightMargin: 5
            passwordMaskDelay: 1000
            maximumLength: 244
            visible: true
            verticalAlignment: TextInput.AlignVCenter
            echoMode: TextInput.Password
            color: "#dcdcdc"
            focus: false
          }
        }
      }
    }
  }
}
