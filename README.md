# IslandOS Stable Edition

IslandOS is a SwiftUI iPhone app with a dark neon dashboard, local Memory Capsule, focus countdown, stopwatch, and selectable themes.

## Stable edition changes

- Removed the WidgetKit extension target and embedded `.appex`.
- Removed ActivityKit/Live Activity code.
- Kept the main app bundle identifier: `com.suvotactic.islandos`.
- Added working in-app focus countdown, stopwatch, local completion notification, and persistent theme selection.
- Kept Memory Capsule notes stored locally with `@AppStorage`.

This edition does not provide custom Lock Screen Live Activities or Dynamic Island timer UI. Those require an ActivityKit/WidgetKit extension and compatible signing for that extension.

## Build

The GitHub Actions workflow generates the Xcode project with XcodeGen, builds an unsigned iOS archive, and packages `IslandOS-Stable-unsigned.ipa` as an artifact. Download the artifact from the completed workflow run and sign it with ESign.
