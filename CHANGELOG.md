# Changelog

All notable changes to Nostr Desktop Notifications are documented here.

This project follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.1] - 2026-12-22

### Changed

- Keep relay subscriptions open without replaying the feed every two minutes. Fetch missing profiles and parent notes in batches and drop them when they leave the feed.

### Fixed

- A reply can appear in the feed even if it arrived first as context for another note.

### Removed

- Removed the Fountain, Halo and Shosho logos because their redistribution terms were unclear. If you used one, the bar now shows the Feather icon.

## [2.0.0] - 2026-12-13

### Changed

- The plugin now uses `io.github.dergigi.nostr-desktop-notifications` and stores its preferences and avatar cache separately from Omastr. Existing users should follow the [1.x migration instructions](README.md#upgrade-from-1x).
- The feed loads rows as you scroll and keeps your place when new notes arrive. Use Page Up, Page Down, Home and End to navigate.
- Header and feed avatars line up. Reply and mention labels leave more room for names.

### Fixed

- Use Omarchy’s palette on Qt 6.12 and size the widget for vertical bars.

## [1.3.0] - 2026-12-13

### Added

- Choose **njump.to** under **Open in** for panel rows and desktop alerts.

### Changed

- The bar icon shows unread activity in color and turns grayscale when caught up. Monochrome logos turn blue. This replaces the unread dot.

## [1.2.0] - 2026-12-13

### Added

- Choose any of the 33 client logos from Feather Android or the generic Nostr icon in Settings. Changing the icon leaves the link handler and filters alone.

### Changed

- The bar icon picker replaces the generic icon switch and preserves its selection.

## [1.1.0] - 2026-12-13

### Added

- Open panel rows and desktop alerts in the default Nostr application.
- Connect with an npub, NIP-05 address or bare domain.
- Choose between the Feather logo and the generic Nostr icon.

### Changed

- Show a small unread dot in place of notification counts.
- Enable replies and mentions by default and let each filter be changed separately.

### Fixed

- Open the actual reply when it references a parent note.
- Give bar icons explicit dimensions so they remain visible.
- Keep subscriptions open to new events after the initial sync.

[Unreleased]: https://github.com/dergigi/nostr-desktop-notifications/compare/v2.0.1...HEAD
[2.0.1]: https://github.com/dergigi/nostr-desktop-notifications/compare/v2.0.0...v2.0.1
[2.0.0]: https://github.com/dergigi/nostr-desktop-notifications/compare/v1.3.0...v2.0.0
[1.3.0]: https://github.com/dergigi/nostr-desktop-notifications/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/dergigi/nostr-desktop-notifications/compare/b290b06...v1.2.0
[1.1.0]: https://github.com/dergigi/nostr-desktop-notifications/compare/844baae...b290b06
