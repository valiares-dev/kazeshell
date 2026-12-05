pragma Singleton
// if we add the code below of this it will become singleton
// this means we dont need to add Time as type by typing ```Time {}``` 
// then we can call this time component anywhere as long it was
// inside of Scope Type

// this is an example of Time Type
// Types like this is good for creating UI components
import QtQuick
import Quickshell

// check for Quickshell Types for the OS Integration

Singleton {
    // Spits out the value inside of this function
    id: root

    // add a property to the way to call the value return from the process
    readonly property string time: {
      Qt.formatDateTime(clock.date, "dddd | hh:mm")
    }
        // create an process object
    // Process {
    //     // create a name so we can call it anytime
    //     id: dateProc
    //     // the command will run
    //     command: ['date']
    //     // run the command immediatly
    //     running: true

    //     // StdioCollector will get the data from the command
    //     // to stdout
    //     stdout: StdioCollector {
    //         onStreamFinished: root.time = this.text
    //     }
    // }

    // Timer {
    //     // set to 60 sec = 1 minutes
    //     interval: 1000
    //     // run the command immediately
    //     running: true
    //     // repeat the command
    //     repeat: true
    //     // when it triggers it lets you rerun the process to update
    //     // dateProc will trigggered the run command
    //     onTriggered: dateProc.running = true
    // }

    SystemClock {
      id: clock
      precision: SystemClock.Seconds
    }
}
