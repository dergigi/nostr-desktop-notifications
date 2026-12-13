import QtQuick
import QtQuick.Effects
import qs.Commons

Rectangle {
  id: avatar
  required property string pubkey
  required property string name
  required property string picture
  required property string fontFamily

  width: Style.space(32)
  height: width
  radius: width / 2
  color: Qt.hsla((parseInt(pubkey.slice(0, 2), 16) || 0) / 256, 0.35, 0.32, 1)
  border.width: 1
  border.color: "#30ffffff"

  Text {
    anchors.centerIn: parent
    textFormat: Text.PlainText
    visible: photo.status !== Image.Ready
    text: Array.from(avatar.name.trim())[0]?.toUpperCase() || "?"
    color: "white"
    font.family: avatar.fontFamily
    font.pixelSize: Style.font.title
    font.bold: true
  }

  Image {
    id: photo
    anchors.fill: parent
    visible: status === Image.Ready
    source: avatar.picture
    asynchronous: true
    sourceSize: Qt.size(avatar.width * 2, avatar.height * 2)
    fillMode: Image.PreserveAspectCrop
    layer.enabled: visible
    layer.smooth: true
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: mask
    }
  }

  Rectangle {
    id: mask
    width: avatar.width
    height: avatar.height
    radius: width / 2
    visible: false
    layer.enabled: photo.visible
  }
}
