import QtQuick
import qs.Commons
import qs.Ui

// Bar slot for the Nostr plugin: Nostr icon and the host for
// the feed popup (Panel.qml, kept loaded so the relay sockets stay up).
BarWidget {
  id: root
  moduleName: "io.github.dergigi.nostr-desktop-notifications"

  property string barIcon: panelLoader.item ? panelLoader.item.barIcon : "feather"
  property bool hasUnread: panelLoader.item ? panelLoader.item.hasUnread : false

  function injectPanel() {
    var target = panelLoader.item
    if (!target) return
    if ("bar" in target) target.bar = root.bar
    if ("settings" in target) target.settings = root.settings
    if ("anchorItem" in target) target.anchorItem = button
    if ("hostWidget" in target) target.hostWidget = root
  }

  function togglePanel() {
    if (panelLoader.item && panelLoader.item.toggle) panelLoader.item.toggle()
  }

  // Shape contract for shell.summon/hide/toggle routing (Bar.findPanelWidget
  // requires open/close/opened on the bar-widget root).
  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false

  function open() {
    if (panelLoader.item && panelLoader.item.open) panelLoader.item.open()
  }

  function close() {
    if (panelLoader.item && panelLoader.item.close) panelLoader.item.close()
  }

  // Forwarded so this widget can stand in for the panel as the bar's popout
  // identity: Bar.requestPopout prefers closeForPopoutSwitch over close.
  readonly property bool popoutSwitchClosing: panelLoader.item ? panelLoader.item.popoutSwitchClosing === true : false

  function closeForPopoutSwitch() {
    if (panelLoader.item) panelLoader.item.closeForPopoutSwitch()
  }

  implicitWidth: root.vertical ? root.barSize : button.implicitWidth
  implicitHeight: root.vertical ? button.implicitHeight : root.barSize

  onBarChanged: injectPanel()
  onSettingsChanged: injectPanel()

  Loader {
    id: panelLoader
    active: true
    source: Qt.resolvedUrl("Panel.qml")
    visible: false
    onLoaded: {
      root.injectPanel()
      Qt.callLater(root.injectPanel)
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: ""
    slotSize: Style.bar.iconSlot
    tooltipText: root.hasUnread ? "Nostr · Unread notifications" : "Nostr"

    // The icon loader measures its child before assigning a canvas size.
    iconComponent: Component {
      NotificationIcon {
        width: button.opticalSize
        height: width
        iconId: root.barIcon
        hasUnread: root.hasUnread
        barForeground: button.foreground
      }
    }

    onPressed: function(b) {
      if (b === Qt.RightButton && panelLoader.item) panelLoader.item.clientRefresh()
      else root.togglePanel()
    }
  }
}
