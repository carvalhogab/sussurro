import SwiftUI

// Values sampled directly from the design system's colors.css tokens.
extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}

enum SU {
    // MARK: Base ramp
    static let plum950 = Color(hex: 0x1D0D20)
    static let maroon900 = Color(hex: 0x350D0F)
    static let maroon800 = Color(hex: 0x4A1114)
    static let maroon700 = Color(hex: 0x5E0A0A)
    static let maroon600 = Color(hex: 0x7A1610)
    static let terracotta500 = Color(hex: 0xAD2B09)
    static let terracotta400 = Color(hex: 0xC9552C)
    static let sand300 = Color(hex: 0xD8A98C)
    static let beige200 = Color(hex: 0xEFDBCB)
    static let cream100 = Color(hex: 0xF7ECE8)
    static let cream050 = Color(hex: 0xF9F0EA)

    // MARK: Semantic surfaces
    static let surfaceInk = plum950
    static let surfaceDeep = maroon900
    static let surfaceRaised = maroon800
    static let surfaceGlass = cream100.opacity(0.08)
    static let surfaceVeil = Color(hex: 0x1D0D20, alpha: 0.55)

    // MARK: Semantic text
    static let textVoice = cream100
    static let textVoiceMuted = cream100.opacity(0.68)
    static let textOnAccent = cream100

    // MARK: Lines
    static let borderHairlineInverse = cream100.opacity(0.22)

    // MARK: Gradients
    static let gradientCover = LinearGradient(
        colors: [terracotta500, maroon700, maroon900, plum950],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let gradientMerch = LinearGradient(
        colors: [terracotta500, maroon700, plum950],
        startPoint: .top, endPoint: .bottom
    )
    static func gradientVeilBottom() -> LinearGradient {
        LinearGradient(
            stops: [
                .init(color: Color(hex: 0x1D0D20, alpha: 0.86), location: 0),
                .init(color: Color(hex: 0x1D0D20, alpha: 0.45), location: 0.42),
                .init(color: Color(hex: 0x1D0D20, alpha: 0), location: 1),
            ],
            startPoint: .bottom, endPoint: .top
        )
    }
    static let gradientVeilRadial = RadialGradient(
        colors: [Color(hex: 0x1D0D20, alpha: 0), Color(hex: 0x1D0D20, alpha: 0.72)],
        center: .center, startRadius: 0, endRadius: 340
    )

    // MARK: Shadows
    static let shadowMd = Color(hex: 0x1D0D20, alpha: 0.28)
    static let shadowLg = Color(hex: 0x1D0D20, alpha: 0.45)
}
