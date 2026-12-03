import SwiftUI

/// Reusable "glass" card treatment: blurred, tinted, hairline-outlined —
/// used for the player's proximity panel, the mini player and toasts.
struct GlassPanel: ViewModifier {
    var cornerRadius: CGFloat = SURadius.lg
    var fill: Color = SU.surfaceGlass

    func body(content: Content) -> some View {
        content.background {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(fill)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(SU.borderHairlineInverse, lineWidth: 1)
                )
        }
    }
}

extension View {
    func glassPanel(cornerRadius: CGFloat = SURadius.lg, fill: Color = SU.surfaceGlass) -> some View {
        modifier(GlassPanel(cornerRadius: cornerRadius, fill: fill))
    }

    /// The photo veil used behind every piece of cover art: a soft protective
    /// scrim so cream text always sits legibly over imagery.
    func veilBottom() -> some View {
        overlay(SU.gradientVeilBottom())
    }
}
