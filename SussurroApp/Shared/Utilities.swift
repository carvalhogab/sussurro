import SwiftUI

/// Builds a headline run where a trailing phrase switches from light-italic
/// to bold-italic — the `<em style="font-weight:700">` pattern used
/// throughout the prototype's serif headlines.
func voiceText(_ plain: String, emphasis: String, size: CGFloat, color: Color = SU.textVoice) -> some View {
    (Text(plain).font(SUFont.headline(size)).foregroundColor(color)
        + Text(emphasis).font(SUFont.emphasis(size)).foregroundColor(color))
        // Concatenated Text (regular + emphasis run) doesn't always pick up
        // the surrounding VStack's proposed width for wrapping on its own —
        // this forces it to lay out at its full multi-line height instead of
        // truncating to one line.
        .fixedSize(horizontal: false, vertical: true)
}

/// Cover photography with the app's standard treatment: fills its frame,
/// blurs/desaturates under Modo discreto, and clips to its container.
struct CoverImage: View {
    var name: String
    var blur: CGFloat = 0

    var body: some View {
        Image(name)
            .resizable()
            .scaledToFill()
            .blur(radius: blur)
            .saturation(blur > 0 ? 0.85 : 1)
            .clipped()
    }
}

/// A slow, ambient "drift" — the photography never sits still behind
/// headline moments (the prototype's `suDrift` keyframe: 22–28s, scale
/// 1.03→1.09 with a small upward pan).
struct DriftingCover: View {
    var name: String
    var blur: CGFloat = 0
    var duration: Double = 24

    @State private var drifted = false

    var body: some View {
        CoverImage(name: name, blur: blur)
            .scaleEffect(drifted ? 1.09 : 1.03)
            .offset(y: drifted ? -10 : 0)
            .onAppear {
                withAnimation(.easeInOut(duration: duration).repeatForever(autoreverses: true)) {
                    drifted = true
                }
            }
    }
}

/// The onboarding/paywall/player veil: heavy at the bottom, fading up —
/// keeps cream text legible over photography (`--gradient-veil-bottom`).
struct VeilBottom: View {
    var body: some View {
        SU.gradientVeilBottom()
    }
}

/// Full-bleed radial + linear veil used behind onboarding copy.
struct OnboardingVeil: View {
    var body: some View {
        ZStack {
            SU.gradientVeilRadial
            LinearGradient(
                stops: [
                    .init(color: Color(hex: 0x1D0D20, alpha: 0.94), location: 0.12),
                    .init(color: Color(hex: 0x1D0D20, alpha: 0.35), location: 0.70),
                ],
                startPoint: .bottom, endPoint: .top
            )
        }
    }
}

extension Text {
    /// The "pill eyebrow" chip used on Home's hero card (e.g. "Novo esta semana").
    func pillEyebrow() -> some View {
        self
            .microLabel(SU.cream100)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .overlay(Capsule().strokeBorder(SU.borderHairlineInverse, lineWidth: 1))
    }
}
