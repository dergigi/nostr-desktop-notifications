import QtQuick
import QtQuick.Effects

ClientIcon {
  id: root
  required property bool hasUnread
  required property color barForeground

  // Keep the glyph legible on both light and dark bars.
  readonly property bool darkBar: barForeground.hslLightness > 0.5
  readonly property color unreadColor: darkBar ? "#79c4f2" : "#1266ad"
  foreground: hasUnread ? unreadColor : (darkBar ? "#eeeeee" : "#222222")

  // Detailed marks need their internal shading, including the opaque ones.
  // Single-color marks already use the foreground via ClientIcon.
  layer.enabled: !iconInfo.tint && (!hasUnread || iconInfo.monochrome === true)
                 && GraphicsInfo.api !== GraphicsInfo.Software
  layer.effect: MultiEffect {
    saturation: root.hasUnread ? 0 : -1
    colorization: root.hasUnread ? 1 : 0
    colorizationColor: root.unreadColor
  }
}
