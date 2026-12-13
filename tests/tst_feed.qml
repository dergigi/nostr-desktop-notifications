import QtQuick
import QtTest
import ".."

Item {
  width: 380
  height: 480

  NotificationFeed {
    id: feed
    anchors.fill: parent
    events: []
    spacing: 10
    delegate: Item {
      required property var entry
      width: feed.width
      height: entry.size
    }
  }

  TestCase {
    name: "NotificationFeed"
    when: windowShown

    function topNote() {
      const index = feed.indexAt(15, feed.contentY + 15)
      return feed.model.get(index).entry.id
    }

    function test_preservePosition() {
      const notes = []
      for (let i = 0; i < 100; ++i) notes.push({ id: String(i), size: 40 + (i % 3) * 15 })
      feed.events = notes
      tryCompare(feed, "count", 100)
      feed.forceLayout()
      verify(feed.contentItem.children.length < 30)
      feed.forceActiveFocus()
      keyClick(Qt.Key_PageDown)
      tryVerify(() => feed.contentY > 0)
      const anchor = topNote()
      feed.events = [{ id: "new", size: 70 }].concat(notes.slice(0, 99))
      tryVerify(() => feed.model.get(0).entry.id === "new")
      feed.forceLayout()
      compare(topNote(), anchor)
      keyClick(Qt.Key_End)
      tryVerify(() => feed.atYEnd)
      keyClick(Qt.Key_Home)
      tryVerify(() => feed.atYBeginning)
      feed.events = []
      tryCompare(feed, "count", 0)
      compare(feed.contentY, feed.originY)
    }
  }
}
