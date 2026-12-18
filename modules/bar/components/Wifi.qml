pragma Singleton

import Quickshell 
import Quickshell.Networking
import QtQuick 


Singleton {
  id: root 

  readonly property var wifiDevice: Networking.devices.values?.find(d => d.networks.values.some(n => n.connected)) ?? null;
  readonly property var network: wifiDevice?.networks.values.find(n => n.connected) ?? null;
  readonly property bool wifiIcon: Networking.wifiEnabled;
  property var wifiAccessPoint: {
    var list = Networking.devices.values 
    console.warn(list.length)
    for (var i = 0; i < list.length; i++) {
      var d = list[i];
      console.warn("did it work?" , d.name)
      if (d.type === DeviceType.Wifi) return d; 
    }

    return null;
  }
}
