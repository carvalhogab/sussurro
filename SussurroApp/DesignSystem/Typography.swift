import SwiftUI

// Font roles from tokens/typography.css. The original design uses the
// commercial typeface Tiempos Fine for every serif/voice role; it is not
// included in this repository (licensed font). The app falls back to the
// system serif (New York), which keeps the same editorial feel. To use
// Tiempos Fine, add your licensed OTFs to the target, list them under
// UIAppFonts in Info.plist, and swap `serif` back to `.custom(...)`.
// The sans role uses the system font (San Francisco).
enum SUFont {
    private static func serif(_ size: CGFloat, weight: Font.Weight = .regular, italic: Bool = false) -> Font {
        let font = Font.system(size: size, weight: weight, design: .serif)
        return italic ? font.italic() : font
    }

    private static func sans(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    // Voice (serif italic) roles — size passed per usage, matching the many
    // one-off font-size overrides in the source prototype.
    static func headline(_ size: CGFloat) -> Font { serif(size, weight: .light, italic: true) }
    static func emphasis(_ size: CGFloat) -> Font { serif(size, weight: .bold, italic: true) }
    static func title(_ size: CGFloat = 24) -> Font { serif(size, weight: .regular, italic: false) }
    static func lede(_ size: CGFloat = 20) -> Font { serif(size, weight: .light, italic: true) }
    static func marker(_ size: CGFloat = 14) -> Font { serif(size, weight: .light, italic: true) }

    // UI (sans) roles
    static func body(_ size: CGFloat = 16) -> Font { sans(size) }
    static func bodySm(_ size: CGFloat = 14) -> Font { sans(size) }
    static func label(_ size: CGFloat = 13) -> Font { sans(size, weight: .medium) }
    static func micro(_ size: CGFloat = 11) -> Font { sans(size) }
}

enum SUTracking {
    static let voice: (CGFloat) -> CGFloat = { size in -0.01 * size }
    static let label: (CGFloat) -> CGFloat = { size in 0.14 * size }
    static let marker: (CGFloat) -> CGFloat = { size in 0.3 * size }
}

/// The recurring "micro uppercase label" treatment used throughout the
/// prototype for eyebrows, plan names, section labels, timestamps.
/// `tracking(_:)` is a `Text`-only API (it sets per-glyph-run letter
/// spacing), so this is a `Text` extension rather than a generic
/// `ViewModifier` — every call site in the app applies it directly to text.
extension Text {
    func microLabel(_ color: Color = SU.textVoiceMuted) -> some View {
        self
            .font(SUFont.micro())
            .tracking(SUTracking.label(11))
            .textCase(.uppercase)
            .foregroundColor(color)
    }
}
