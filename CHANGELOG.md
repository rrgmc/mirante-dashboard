# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

## [1.1.1] - 2027-01-01

### Changed

- The disk image of the example app is signed and notarized by Apple, so macOS starts it without a detour through System Settings.

## [1.1.0] - 2027-01-01

### Added

- Each release has the example app as a setup for Windows and a disk image for macOS, to try the dashboards without building anything.

## [1.0.0] - 2027-01-01

### Added

- `DashboardPage::moveFocus()` moves the focus to the next panel on a side, and `switchTab()` opens the next or the previous tab of a tab group. The app chooses the keys.
- `DashboardDisplay::setMaximizeKey()` gives the key that the tooltip of the maximize button names.

### Fixed

- The tooltip of the maximize button no longer names Ctrl+Shift+M in an app that has no such key. An app that has one gives it to `DashboardDisplay::setMaximizeKey()`.

## [0.1.0] - 2027-01-01

### Added

- The first version of the library, with the dashboards of High Raven: `Mirante::Dashboard` and `Mirante::Look`.
