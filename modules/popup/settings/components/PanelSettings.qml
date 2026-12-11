import QtQuick
import QtQuick.Layouts
import qs.components

Item {
  id: root

  default property alias content: column.data   // panels go into the column
  property int spacing: 10

  Flickable {
    id: flick
    anchors.fill: parent
    contentWidth: width
    contentHeight: column.implicitHeight
    clip: true
    boundsBehavior: Flickable.StopAtBounds

    ColumnLayout {
      id: column
      width: flick.width - 14        // leaves room for the scrollbar
      spacing: root.spacing
    }
  }

  // minimal scrollbar, only visible when there is something to scroll
  Rectangle {
    visible: flick.visibleArea.heightRatio < 1
    anchors.right: parent.right
    width: 4
    radius: 2
    y: flick.visibleArea.yPosition * flick.height
    height: flick.visibleArea.heightRatio * flick.height
    color: Colors.md3.outline
  }
}
