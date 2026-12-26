pragma Singleton

import Quickshell
import Quickshell.Services.UPower

Singleton {
  readonly property var batt: UPower.devices.values.find(b => b.isLaptopBattery)
  readonly property var onBat: UPower.onBattery ? "Battery" : "Plugged In"
  readonly property var timetofull: Math.round(UPower.displayDevice.timeToFull / 60)
  readonly property var percent: { Math.round(batt.percentage * 100) }
  readonly property bool hasPerformProf: PowerProfiles.hasPerformanceProfile
  readonly property var state: {
    switch(batt.state) {
      case UPowerDeviceState.Charging: return "Charging"
      case UPowerDeviceState.PendingCharge: return "Pending Charging"
      case UPowerDeviceState.Discharging: return "Discharging"
      case UPowerDeviceState.Empty: return "Empty"
      case UPowerDeviceState.Unknown: return "Unknown"
      case UPowerDeviceState.FullyCharged: return "Fully Charged"
      case UPowerDeviceState.PendingDischarge: return "Pending Dischange"
    }
  }

  readonly property string battIcon: { 
    if(!batt) return "battery_unknown";
    switch(batt.state) {
      case UPowerDeviceState.Charging: return "battery_charging_full"
    }
    const p = batt.percentage
    if(p < 0.05) return "battery_0_bar";
    if(p < 0.1) return "battery_1_bar";
    if(p < 0.2) return "battery_2_bar";
    if(p < 0.4) return "battery_3_bar";
    if(p < 0.6) return "battery_4_bar";
    if(p < 0.8) return "battery_5_bar";
    if(p < 0.9) return "battery_6_bar";
    return "battery_full"
  }

  function changePowerProfile(prof) {
    PowerProfiles.profile = prof 
  }
} 
