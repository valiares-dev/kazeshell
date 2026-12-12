pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: root

  // 0.0 – 1.0
  property real value: 0
  readonly property int percent: Math.round(value * 100)
  property bool dirty: false

  // call from the slider
  function set(v) {
    value = Math.max(0.01, Math.min(1, v))
    if (setProc.running) dirty = true
    else apply()
  }

  function apply() {
    dirty = false
    setProc.command = ["brightnessctl", "-c", "backlight", "set", root.percent + "%"]
    setProc.running = true
  }

  function refresh() {
    if (!readProc.running) readProc.running = true
  }

  // one process at a time; if the value changed meanwhile, run again
  Process {
    id: setProc
    onExited: if (root.dirty) root.apply()
  }

  Process {
    id: readProc
    command: ["brightnessctl", "-m", "-c", "backlight"]
    stdout: StdioCollector {
      onStreamFinished: {
        const f = text.trim().split(",")
        if (f.length >= 5 && !setProc.running && !root.dirty)
          root.value = parseInt(f[2]) / parseInt(f[4])
      }
    }
  }

  // pick up changes made elsewhere (keyboard keys, other tools)
  Timer {
    interval: 2000
    running: true
    repeat: true
    onTriggered: root.refresh()
  }

  Component.onCompleted: refresh()
}
