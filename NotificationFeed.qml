import QtQuick
import QtQuick.Controls

ListView {
  id: feed
  required property var events
  clip: true
  boundsBehavior: Flickable.StopAtBounds
  flickableDirection: Flickable.VerticalFlick
  currentIndex: -1
  cacheBuffer: Math.max(0, height / 2)
  ScrollBar.vertical: ScrollBar {}

  // Events are immutable and newest first. Insert and remove only changed
  // rows so the ListView keeps the same note under the reader's pointer.
  model: ListModel {
    id: rows
    dynamicRoles: true
  }
  onEventsChanged: Qt.callLater(syncRows)
  Component.onCompleted: syncRows()

  function syncRows() {
    if (!events.length) { rows.clear(); return }
    const top = atYBeginning || !rows.count
    const keep = new Set(events.map(note => note.id))
    for (let i = rows.count - 1; i >= 0; --i) {
      if (!keep.has(rows.get(i).entry.id)) rows.remove(i)
    }
    for (let i = 0; i < events.length; ++i) {
      if (i >= rows.count || rows.get(i).entry.id !== events[i].id)
        rows.insert(i, {entry: events[i]})
    }
    if (top) positionViewAtBeginning()
  }

  Keys.onPressed: function(event) {
    const step = Math.max(1, height * 0.9)
    switch (event.key) {
    case Qt.Key_Home: positionViewAtBeginning(); break
    case Qt.Key_End:
      positionViewAtEnd()
      // Repeat after offscreen rows have supplied their actual heights.
      Qt.callLater(function() { feed.positionViewAtEnd() })
      break
    case Qt.Key_PageUp: contentY = Math.max(originY, contentY - step); break
    case Qt.Key_PageDown: contentY = Math.min(originY + Math.max(0, contentHeight - height), contentY + step); break
    default: return
    }
    event.accepted = true
  }
}
