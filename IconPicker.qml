import QtQuick
import qs.Commons
import qs.Ui
import "ClientIcons.js" as ClientIcons

Column {
  id: picker
  required property string selection
  required property color foreground
  signal chosen(string iconId)
  spacing: Style.space(6)

  Item {
    width: parent.width
    height: Math.max(title.implicitHeight, current.implicitHeight)

    Text {
      id: title
      textFormat: Text.PlainText
      text: "BAR ICON"
      color: Util.alpha(picker.foreground, 0.6)
      font.family: Style.font.family
      font.pixelSize: Style.font.caption
      font.bold: true
      anchors.verticalCenter: parent.verticalCenter
    }
    Text {
      id: current
      textFormat: Text.PlainText
      text: ClientIcons.resolve(picker.selection).name
      color: picker.foreground
      font.family: Style.font.family
      font.pixelSize: Style.font.body
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  Grid {
    id: grid
    width: parent.width
    columns: 7
    spacing: Style.space(4)
    readonly property real cell: Math.floor((width - spacing * (columns - 1)) / columns)

    Repeater {
      model: ClientIcons.icons

      Button {
        id: option
        required property var modelData
        width: grid.cell
        height: Math.min(width, Style.space(40))
        focusable: true
        tooltipText: modelData.name
        Accessible.name: modelData.name
        Accessible.role: Accessible.RadioButton
        Accessible.checked: selected
        selected: picker.selection === modelData.id
        foreground: picker.foreground
        onClicked: picker.chosen(modelData.id)

        ClientIcon {
          anchors.centerIn: parent
          iconId: option.modelData.id
          foreground: option.selected ? Style.selectedStateColor(option.foreground, option.accent) : option.foreground
          width: Math.min(Style.space(23), option.height - Style.space(6))
          height: width
        }
      }
    }
  }
}
