# IslandOS MVP

A SwiftUI starter implementation of IslandOS: a dark neon personal dashboard with a local Memory Capsule note, a basic focus-session Live Activity, and a WidgetKit Live Activity extension that supplies Dynamic Island layouts on supported iPhones.

## Build on GitHub Actions

1. Replace the contents of your existing repository with this project (or upload these files into a new branch first).
2. Keep `.github/workflows/ios-build.yml` in the repository.
3. Push to `main` or manually run **Build unsigned IslandOS IPA** from the Actions tab.
4. Download the `IslandOS-unsigned-IPA` artifact.

The build uses XcodeGen and a macOS GitHub Actions runner. The IPA is unsigned and must be signed with a valid certificate and provisioning profile before installation.

## Project identifiers

- App target / scheme: `IslandOS`
- App bundle ID: `com.suvotactic.islandos`
- Widget extension bundle ID: `com.suvotactic.islandos.widgets`
- Minimum iOS: 17.0

If your signing service uses an explicit App ID, update it to match the new app bundle ID and make sure the provisioning profile supports the widget extension too. Do not share signing certificates or private keys.

## Included in this MVP

- Futuristic dark dashboard with neon violet and cyan styling
- Home, Memory, and Studio tabs
- Simple locally stored quick note using AppStorage
- 25-minute focus Live Activity start/end controls
- Lock Screen Live Activity and Dynamic Island presentation

This is an initial MVP, not the complete long-term IslandOS roadmap. It does not yet include cloud sync, AI features, travel planning, persistent task management, or a full theme editor.
