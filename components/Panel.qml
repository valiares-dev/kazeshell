import Quickshell
import QtQuick 
import QtQuick.Layouts 
import qs.components

Rectangle {
  id: root 

  Layout.fillWidth: true
  implicitHeight: inner.implicitHeight + 24
  radius: 8
  color: Colors.md3.surface_container

  default property alias content: inner.data 

  ColumnLayout { 
    id: inner

    anchors.fill: parent 
    anchors.margins: 12
    spacing: 10
  }
}

