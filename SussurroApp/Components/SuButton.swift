import SwiftUI

enum SuButtonVariant {
    case primary, secondary, ghost, inverse, outlineInverse
}

enum SuButtonSize: Equatable {
    case sm, md, lg

    var height: CGFloat {
        switch self {
        case .sm: return SUSpace.controlHSm
        case .md: return SUSpace.controlH
        case .lg: return SUSpace.controlHLg
        }
    }
    var horizontalPadding: CGFloat {
        switch self {
        case .sm: return SUSpace.s16
        case .md: return SUSpace.s24
        case .lg: return SUSpace.s32
        }
    }
    var fontSize: CGFloat {
        switch self {
        case .sm: return 13
        case .md: return 14
        case .lg: return 16
        }
    }
}

/// The brand's action control: a capsule, sans-serif, never shouting (components/core/Button.jsx).
struct SuButton: View {
    var title: String
    var icon: SuIconName? = nil
    var variant: SuButtonVariant = .primary
    var size: SuButtonSize = .md
    var fullWidth: Bool = false
    var action: () -> Void

    private var background: Color {
        switch variant {
        case .primary: return SU.maroon700
        case .secondary, .ghost: return .clear
        case .inverse: return SU.cream100
        case .outlineInverse: return .clear
        }
    }
    private var foreground: Color {
        switch variant {
        case .primary: return SU.cream100
        case .secondary, .ghost: return SU.maroon700
        case .inverse: return SU.maroon900
        case .outlineInverse: return SU.textVoice
        }
    }
    private var borderColor: Color? {
        switch variant {
        case .secondary: return Color(hex: 0x350D0F, alpha: 0.16) // --border-hairline
        case .outlineInverse: return SU.borderHairlineInverse
        default: return nil
        }
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: SUSpace.s8) {
                if let icon {
                    SuIcon(name: icon, size: size == .lg ? 18 : 16)
                }
                Text(title)
                    .font(SUFont.body(size.fontSize).weight(.medium))
                    .tracking(0.01 * size.fontSize)
            }
            .foregroundColor(foreground)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .frame(height: size.height)
            .padding(.horizontal, size.horizontalPadding)
            .background(background, in: Capsule())
            .overlay {
                if let borderColor {
                    Capsule().strokeBorder(borderColor, lineWidth: 1)
                }
            }
            .contentShape(Capsule())
        }
        .buttonStyle(SuPressStyle())
    }
}
