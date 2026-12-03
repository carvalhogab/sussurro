# Sussurro

Sussurro is an app for pleasure through audio stories. This repo is its native iOS (SwiftUI) implementation, designed and built with Claude Code. The full flow runs on static content: no backend and no real audio playback.

Designed by [Gabriela Bueno](https://gabrielabueno.framer.website).

## What's inside

Ten screens, from onboarding to settings:

Onboarding (3 steps) → Paywall → Home → Episode → Series → Now playing → Sleep timer → Search → Library → Profile

- **Design system in code:** colour, spacing, motion and typography tokens live in `SussurroApp/DesignSystem/`, with reusable components (button, tag, switch, section marker, wordmark) in `SussurroApp/Components/`.
- **Motion principle:** "Nothing bounces. Everything breathes: long, soft, cross-fading."
- **Wordmark as vector:** the logo is drawn from its original path data with a small SVG-path parser (`SVGPathParser.swift`).
- **State:** a single flat screen state machine in `SussurroApp/State/AppState.swift`.

## Typography

The original design uses the commercial typeface Tiempos Fine. It is not included here because of its licence, so the app uses the system serif (New York) for headlines and the system font (San Francisco) for UI text. If you hold a licence, add the OTFs to the target, list them under `UIAppFonts` in `Info.plist`, and switch `serif` in `Typography.swift` back to `.custom(...)`.

## Building

1. Install [XcodeGen](https://github.com/yonaskolb/XcodeGen): `brew install xcodegen`
2. From this folder run `xcodegen generate`
3. Open `SussurroApp.xcodeproj` and run on an iPhone simulator (iOS 17+).

## Known gaps

- No real audio engine: playback position is a simulated ticker.
- Face ID lock, Wi-Fi-only downloads and the weekly reminder are UI state only; no permissions are requested.
- Images are single-resolution (1x) JPEGs.
