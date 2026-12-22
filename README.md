# Nostr Desktop Notifications

Read Nostr replies and mentions from the [Omarchy](https://omarchy.org/) bar.
The feather turns blue when you have unread notifications. Click a row to
open the conversation in your Nostr app.

Upgrading from 1.x? [Save your settings first](#upgrade-from-1x).

## Install

On Omarchy 4.6, the shell provides Quickshell, Bash and
`omarchy-notification-send`. Install the other dependencies with the plugin.

```sh
omarchy pkg add qt6-websockets qt6-multimedia-ffmpeg qt6-svg curl xdg-utils
omarchy plugin add https://github.com/dergigi/nostr-desktop-notifications.git --enable
```

Click the feather and enter your npub, a NIP-05 address like
`alice@example.com`, or a domain. A bare domain uses the `_` entry.
The plugin resolves the address over HTTPS once and saves the public key.
You never need to supply a private key.

## Upgrade from 1.x

Versions through 1.3.0 shared Omastr’s plugin ID. Disable the old widget
and copy your settings before [installing](#install) the new one. The copy
keeps your identity, filters and read position and skips any existing file.

```sh
omarchy plugin disable io.github.barrydeen.omastr
state="$HOME/.local/state/omarchy/settings"
cp -n "$state/nostr-notifications.json" "$state/nostr-desktop-notifications.json"
```

## Remove

```sh
omarchy plugin remove io.github.dergigi.nostr-desktop-notifications
```

Removal leaves your local preferences and avatar cache in the paths below.

## Use

- Click the icon to mark the feed as read. It turns grayscale. Right-click to refresh.
- Scroll with the wheel or touchpad. Page Up and Page Down move through the feed. Home and End jump to the newest and oldest notes.
- The gear menu has separate filters for replies, mentions, reposts, reactions and zaps. Replies and mentions start enabled.
- **Open in** controls where rows and desktop alerts open. Choose a web client such as **njump.to** or use a native `nostr:` handler like [Feather Desktop](https://github.com/dergigi/feather-desktop). Check yours with `xdg-mime query default x-scheme-handler/nostr`.
- **Bar icon** offers 31 local icons. Changing it leaves your link handler alone.

![Notification panel with sample replies and mentions](preview.png)

## Relay and privacy notes

The widget keeps WebSocket subscriptions open on your NIP-65 read relays.
It fetches public profiles, thread context and public mutes. It can miss
events that require authentication and cannot read private mutes.
It relies on relays for event authenticity and does not verify signatures.
Avatars and inline media can load from third-party hosts.

Settings live in `~/.local/state/omarchy/settings/nostr-desktop-notifications.json`.
The avatar cache lives in `~/.cache/omarchy/nostr-desktop-notifications/avatars/`.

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
