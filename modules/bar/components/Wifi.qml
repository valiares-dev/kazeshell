pragma Singleton

import Quickshell 
import Quickshell.Networking
import QtQuick 


Singleton {
  id: root 

  readonly property var wifiDevice: Networking.devices.values?.find(d => d.networks.values.some(n => n.connected)) ?? null;
  readonly property var network: wifiDevice?.networks.values.find(n => n.connected) ?? null;
  readonly property bool wifiIcon: Networking.wifiEnabled;
}
