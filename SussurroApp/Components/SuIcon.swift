import SwiftUI

/// Semantic icon names used throughout the prototype (su-icons.jsx), mapped
/// to SF Symbols — a native-appropriate substitute for the prototype's
/// offline Lucide-geometry set, keeping the same monochrome/currentColor
/// outline character called for by the design system.
enum SuIconName: String {
    case moon, eyeOff, bell, play, pause, bookmark, search, userRound, discThree
    case chevronLeft, chevronRight, chevronDown
    case rotateCCW, rotateCW, back15, forward15
    case ellipsis, timer, lock, check, headphones, sparkles, arrowDownToLine

    var systemName: String {
        switch self {
        case .moon: return "moon.fill"
        case .eyeOff: return "eye.slash"
        case .bell: return "bell"
        case .play: return "play.fill"
        case .pause: return "pause.fill"
        case .bookmark: return "bookmark"
        case .search: return "magnifyingglass"
        case .userRound: return "person.crop.circle"
        case .discThree: return "record.circle"
        case .chevronLeft: return "chevron.left"
        case .chevronRight: return "chevron.right"
        case .chevronDown: return "chevron.down"
        case .rotateCCW: return "arrow.counterclockwise"
        case .rotateCW: return "arrow.clockwise"
        case .back15: return "gobackward.15"
        case .forward15: return "goforward.15"
        case .ellipsis: return "ellipsis"
        case .timer: return "timer"
        case .lock: return "lock.fill"
        case .check: return "checkmark"
        case .headphones: return "headphones"
        case .sparkles: return "sparkles"
        case .arrowDownToLine: return "arrow.down.to.line"
        }
    }
}

struct SuIcon: View {
    var name: SuIconName
    var size: CGFloat = 18
    var label: String? = nil

    var body: some View {
        Image(systemName: name.systemName)
            .font(.system(size: size, weight: .regular))
            .frame(width: size, height: size)
            .accessibilityLabel(label ?? "")
            .accessibilityHidden(label == nil)
    }
}
