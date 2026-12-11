import Quickshell.Io 
import Quickshell 
import QtQuick 

Scope {
  id: root 

  property string command: ""

  Process {
    id: proc
    command: ["sh","-c", root.command]
    running: true
  }
}
