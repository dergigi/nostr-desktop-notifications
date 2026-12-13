import QtQuick
import QtTest
import ".."
import "../ClientIcons.js" as ClientIcons

Item {
  width: 40
  height: 40

  NotificationIcon {
    id: icon
    anchors.fill: parent
    iconId: "feather"
    barForeground: "#eeddbb"
    hasUnread: false
  }

  TestCase {
    name: "NotificationIcon"
    when: windowShown

    function test_unread_data() {
      const rows = []
      for (const i of ClientIcons.icons) rows.push(
        { tag: i.id + "-dark", id: i.id, foreground: "#eeddbb" },
        { tag: i.id + "-light", id: i.id, foreground: "#332211" }
      )
      return rows
    }

    function checkColor(expected) {
      waitForRendering(icon, 100)
      const image = grabImage(icon)
      let visible = false
      let colorful = false
      for (let y = 0; y < image.height; y++) {
        for (let x = 0; x < image.width; x++) {
          const pixel = image.pixel(x, y)
          if (pixel.a < 0.5) continue
          visible = true
          if (Math.max(pixel.r, pixel.g, pixel.b) - Math.min(pixel.r, pixel.g, pixel.b) > 0.06)
            colorful = true
        }
      }
      verify(visible)
      compare(colorful, expected)
    }

    function test_unread(data) {
      icon.barForeground = data.foreground
      icon.iconId = data.id
      tryCompare(icon, "status", Image.Ready, 250)
      icon.hasUnread = true
      checkColor(true)
      icon.hasUnread = false
      checkColor(false)
    }
  }
}
