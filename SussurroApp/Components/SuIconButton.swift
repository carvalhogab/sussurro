import SwiftUI

enum SuIconButtonVariant: Equatable {
    case ghost, filled, inverse, glass
}

enum SuIconButtonSize {
    case sm, md, lg

    var dimension: CGFloat {
        switch self {
        case .sm: return 34
        case .md: return 44
        case .lg: return 54
        }
    }
}

/// A round, icon-only control — playback, close, favourite (su-icons.jsx SuIconButton).
struct SuIconButton: View {
    var icon: SuIconName
    var label: String
    var variant: SuIconButtonVariant = .ghost
    var size: SuIconButtonSize = .md
    var action: () -> Void

    private var background: Color {
        switch variant {
        case .ghost: return .clear
        case .filled: return SU.maroon700
        case .inverse: return SU.cream100
        case .glass: return SU.surfaceGlass
        }
    }

    private var foreground: Color {
        switch variant {
        case .ghost: return SU.maroon700
        case .filled: return SU.cream100
        case .inverse: return SU.maroon900
        case .glass: return SU.textVoice
        }
    }

    var body: some View {
        let d = size.dimension
        Button(action: action) {
            SuIcon(name: icon, size: (d * 0.42).rounded(), label: label)
                .foregroundColor(foreground)
                .frame(width: d, height: d)
                .background {
                    if variant == .glass {
                        Circle().fill(.ultraThinMaterial)
                    }
                    Circle().fill(background)
                }
                .clipShape(Circle())
                .contentShape(Circle())
        }
        .buttonStyle(SuPressStyle())
    }
}

/// Shared press treatment — "nothing bounces": a soft scale-down, no springs.
struct SuPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? SUMotion.pressScale : 1)
            .animation(SUMotion.instant, value: configuration.isPressed)
    }
}
