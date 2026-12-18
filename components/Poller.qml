import Quickshell
import Quickshell.Io
import QtQuick

// Use to make it
Scope {
    id: root

    property string command: ""
    property int interval: 3000
    property string value: ""
    property bool run: false

    Process {
        id: proc
        command: ["sh","-c", root.command]
        running: run
        stdout: StdioCollector {
            onStreamFinished: root.value = this.text.trim()
        }
    }

    Timer {
        interval: root.interval
        running: true
        repeat: true
        onTriggered: proc.running = true
    }
}

