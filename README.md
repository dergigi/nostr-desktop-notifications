# Nostr Desktop Notifications

A read-only [Omarchy](https://omarchy.org/) bar plugin for Nostr replies and
mentions. The icon turns colorful for unread activity and grayscale when
you’re caught up. Click a notification to open the
conversation in your desktop’s default Nostr app.

This is a fork of [Omastr](https://github.com/barrydeen/omastr). It keeps the
original plugin ID and settings so existing installations can switch without
losing their identity or read position. Install only one at a time.

## Install

```sh
omarchy pkg add qt6-websockets qt6-multimedia-ffmpeg qt6-svg curl
omarchy plugin add https://github.com/dergigi/nostr-desktop-notifications.git --enable
```

Click the feather. Enter an npub, a NIP-05 address such as
`alice@example.com`, or a bare domain. A domain uses the `_` entry. The plugin
resolves the address once over HTTPS and saves the public key locally.
It never needs a signer or private key.

## Use

- Click the bar icon to open the feed and mark it read. Right-click to refresh subscriptions.
- Click a row or a new desktop notification to open a `nostr:nevent` link.
  Check the registered app with `xdg-mime query default x-scheme-handler/nostr`.
  [Feather Desktop](https://github.com/dergigi/feather-desktop) is one option.
- Open the gear menu and choose a logo under **Bar icon**. Hover to see
  client names. Feather is the default, with the generic Nostr ostrich next
  to it. All 34 choices are bundled locally.
- **Open in** defaults to your native app. Select **njump.to** to open
  events in the browser through the njump gateway. The icon is independent
  of this setting.
- Replies and mentions start enabled. The gear menu has separate switches
  for replies, mentions, reposts, reactions and zaps. Existing settings take precedence.

## Relay and privacy notes

The plugin discovers read relays from your NIP-65 list and keeps WebSocket
subscriptions open while the widget is loaded. It also queries public profile,
context and mute data. Private mutes and events behind authentication may be
unavailable. The widget inherits Omastr’s reliance on relays for event authenticity.
It does not independently verify signatures. Remote avatars and inline media can
load from third-party hosts.

Identity, read position and preferences live in
`~/.local/state/omarchy/settings/nostr-notifications.json`.
Notification avatars are cached in `~/.cache/omarchy/nostr/avatars/`.

## Development

```sh
node test-links.cjs
node test-icons.cjs
QT_QUICK_BACKEND=rhi QT_QPA_PLATFORM=offscreen /usr/lib/qt6/bin/qmltestrunner -input tests
omarchy plugin validate "$PWD"
omarchy agent look plugin "$PWD"
```

See the [changelog](CHANGELOG.md) for release notes.

## Credits

MIT. Based on [Omastr](https://github.com/barrydeen/omastr) by barrydeen.
See [client icon sources and notices](icons/README.md).
The [Feather logo](icons/feather.svg) comes from Feather Desktop
([license](icons/feather-LICENSE)). The generic icon comes from
[nostr-8bit-icons](https://github.com/erikhodl/nostr-8bit-icons).
