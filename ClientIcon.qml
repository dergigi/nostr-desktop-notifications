import QtQuick
import QtQuick.Controls.impl as ControlsImpl
import "ClientIcons.js" as ClientIcons

ControlsImpl.IconImage {
  required property string iconId
  required property color foreground
  readonly property var iconInfo: ClientIcons.resolve(iconId)
  sourceSize: Qt.size(64, 64)
  source: Qt.resolvedUrl(iconInfo.file)
  color: iconInfo.tint ? foreground : "transparent"
  fillMode: Image.PreserveAspectFit
}
