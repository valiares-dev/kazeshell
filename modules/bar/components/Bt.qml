pragma Singleton

import Quickshell
import Quickshell.Bluetooth

Singleton {
  readonly property var adapter: Bluetooth.defaultAdapter
  readonly property string btIcon: { 
    switch (adapter?.state) {
      case BluetoothAdapterState.Enabled: return "bluetooth";
      case BluetoothAdapterState.Enabling: return "bluetooth_searching";
      case BluetoothAdapterState.Disabled: return "bluetooth_disabled";
      case BluetoothAdapterState.Disabling: return "bluetooth_disabled";
      default: return "bluetooth_disabled";
    }
  }
}
