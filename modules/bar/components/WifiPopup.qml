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

  SectionHeader { icon: "speed"; label: "Network Speed"; }

  // The values spits out for the 
  property real downMbps: NaN
  property real upMbps: NaN

  // Statistics for the Internet speed 
  GridLayout {
    id: layout
    columns: 2
    rows: 1
    columnSpacing: 10
    rowSpacing: 10

    // Memory Usage
    Stats {
      iconLabel: "download"
      value: isNaN(root.downMbps) ? "-" : root.downMbps.toFixed(1) + " Mbps"
      titleLabel: "Download Speed "
    }
    // GPU Temps
    Stats {
      iconLabel: "upload"
      value: isNaN(root.upMbps) ? "-" : root.upMbps.toFixed(1) + " Mbps"
      titleLabel: "Upload Speed "
    }
  }

  // This is connected at the bottom CmdExec Command name netspeed
  Button {
    id: netspeedbtn
    Layout.fillWidth: true
    onClicked: netspeed.run()

    contentItem: Text {
      id: netspeedicon 
      text: netspeed.running ? "Testing...." : "Test Network Speed"
      font.family: "ZedMono Nerd Font"
      color: "#8fafbe"
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      elide: Text.ElideRight
      font.pixelSize: 15
    }

    background: Rectangle {
      id: netspeedcon  
      implicitWidth: netspeedicon.font.pixelSize + 15
      implicitHeight: 40
      opacity: enabled ? 1 : 0.3
      border.color: "#8fafbe"
      border.width: 1
      color: root.panelColor 
    }
  }

  SectionHeader { icon: "build"; label: "DNS Server";  }
  
  ColumnLayout {
    RowLayout {
      Text {
        text: "Primary DNS Server"
        color: "#dcdcdc"
        font.family: "ZedMono Nerd Font"
      }

      Item {
        Layout.fillWidth: true
      }

      Text {
        text: showprimarydns.value || "NONE"
        color: "#dcdcdc"
        font.family: "ZedMono Nerd Font"
      }
    }

    RowLayout {
      Text {
        text: "Secondary DNS Server"
        color: "#dcdcdc"
        font.family: "ZedMono Nerd Font"
      }
      Item {
        Layout.fillWidth: true
      }

      Text {
        text: showsecdns.value || "NONE"
        color: "#dcdcdc"
        font.family: "ZedMono Nerd Font"
      }
    }
  }

  // TODO: Add an state when selected on 
  RowLayout {
    spacing: 10
    Button {
      id: nodnsbtn
      Layout.fillWidth: true
      onClicked: root.setDNS("")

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
      }
    }
    Button {
      id: googlecon
      Layout.fillWidth: true
      onClicked: root.setDNS("8.8.8.8 8.8.4.4")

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
      }
    }

    Button {
      id: cloudflarecon
      Layout.fillWidth: true
      onClicked: root.setDNS("1.1.1.1 1.0.0.1")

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
      }
    }
  }

  SectionHeader { icon: "router"; label: "Wi-Fi Connection"; }

  ListView {
    id: list

    property int maxRows: 7         
    property int rowHeight: 40       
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
            color: "#8fafbe"
          }

          Text {
            Layout.fillWidth: true
            font.family: "ZedMono Nerd Font"
            font.pixelSize: 13
            text: modelData.name
            color: "#dcdcdc"
            elide: Text.ElideRight
          }
          // TODO: Give it styling for the states
          Text {
            anchors.right: parent.right 
            text: { 
              if (modelData.connected === true ) { 
                "Connected"
              } else if (modelData.known === true ) {
                "Saved"
              } else { 
                "Secured" 
              }
            }
            color: "#8fafbe"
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
        // TODO: Add button to connect to the wifi with a password
        // TODO: Add UI for settings when disconnecting and showing password 
        Rectangle {
          id: askpsk
          Layout.fillWidth: true
          implicitHeight: askPskInput.implicitHeight + 20
          color: root.panelColor
          border.color: root.borderColor
          visible: false

          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 5
            anchors.rightMargin: 5
            spacing: 10

            TextInput {
              id: askPskInput
              Layout.fillWidth: true
              passwordMaskDelay: 1000
              maximumLength: 244
              verticalAlignment: TextInput.AlignVCenter
              echoMode: TextInput.Password
              color: "#dcdcdc"
            }

            Text {
              text: "Connect"
              font.family: "ZedMono Nerd Font"
              color: "#8fafbe"

              MouseArea {
                anchors.fill: parent
                onClicked: {
                  accessPoint.modelData.connectWithPsk(askPskInput.text)
                  askPskInput.text = ""
                  askpsk.visible = false
                }
              }
            }
          }
        }
      }
    }
  }

  Poller {
    id: showprimarydns
    command: "grep nameserver /etc/resolv.conf | awk 'NR%3==1 {print$2}'"
    run: root.visible
  }

  Poller {
    id: showsecdns
    command: "grep nameserver /etc/resolv.conf | awk 'NR%3==2 {print$2}'"
    run: root.visible
  }

  CmdExec {
    id: netspeed 
    command: "speedtest-cli --json"
    onResult: text => {
      try { const r = JSON.parse(text); root.downMbps = r.download / 1e6; root.upMbps = r.upload / 1e6  }
      catch (e) { root.downMbps = NaN; root.upMbps = NaN }
    }
  }

  CmdExec {
    id: dnschange
  }

  function setDNS(dns) {
    const c = Wifi.network?.name
    if (!c) return
    dnschange.command = `nmcli connection mod "${c}" ipv4.dns "${dns}" ipv4.ignore-auto-dns ${dns ? "yes" : "no"} && nmcli connection up "${c}"`
    dnschange.run()
  }
}
