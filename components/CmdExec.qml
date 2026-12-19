// components/CmdExec.qml
import Quickshell.Io
import QtQuick

QtObject {
  id: root

  property string command: ""
  readonly property bool running: proc.running

  signal finished(int exitCode)
  signal result(string text)

  function run() {
    if (root.command === "" || proc.running) return
    proc.running = true
  }

  property Process _proc: Process {
    id: proc
    command: ["sh", "-c", root.command]
    stdout: StdioCollector {
      onStreamFinished: root.result(text)
    }
    onExited: (exitCode, exitStatus) => root.finished(exitCode)
  }
}
