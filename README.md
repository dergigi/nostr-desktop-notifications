# Nostr Desktop Notifications

A read-only [Omarchy](https://omarchy.org/) bar plugin for Nostr replies and
mentions. A small dot marks unread activity. Click a notification to open the
conversation in your desktop’s default Nostr app.

This is a fork of [Omastr](https://github.com/barrydeen/omastr). It keeps the
original plugin ID and settings so existing installations can switch without
losing their identity or read position. Install only one at a time.

## Install

```sh
omarchy pkg add qt6-websockets qt6-multimedia-ffmpeg qt6-svg curl
omarchy plugin add https://github.com/dergigi/nostr-desktop-notifications.git --enable
```

Click the blue feather. Enter an npub, a NIP-05 address such as
`alice@example.com`, or a bare domain. A domain uses the `_` entry. The plugin
resolves the address once over HTTPS and saves the public key locally.
It never needs a signer or private key.

## Use

- Click the bar icon to open the feed and mark it read. Right-click to refresh subscriptions.
- Click a row or a new desktop notification to open a `nostr:nevent` link.
  Check the registered app with `xdg-mime query default x-scheme-handler/nostr`.
  [Feather Desktop](https://github.com/dergigi/feather-desktop) is one option.
- Open the gear menu to change **Open in** to a web client or enable **Use generic Nostr icon**.
  The icon and link handler are independent.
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
omarchy plugin validate "$PWD"
omarchy agent look plugin "$PWD"
```

## Credits

MIT. Based on [Omastr](https://github.com/barrydeen/omastr) by barrydeen.
The [Feather logo](icons/feather.svg) comes from Feather Desktop
([license](icons/feather-LICENSE)). The generic icon comes from
[nostr-8bit-icons](https://github.com/erikhodl/nostr-8bit-icons).
