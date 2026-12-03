import SwiftUI

/// Selectable content tag — categories, moods, durations (components/core/Tag.jsx).
/// The app only ever uses `tone: voice` (on-dark), so that's the only tone modeled.
struct SuTag: View {
    var title: String
    var selected: Bool = false
    var onSelect: (() -> Void)? = nil

    var body: some View {
        Text(title)
            .font(SUFont.bodySm())
            .foregroundColor(selected ? SU.maroon900 : SU.textVoice)
            .padding(.horizontal, SUSpace.s12)
            .frame(height: 30)
            .background(selected ? SU.cream100 : SU.surfaceGlass, in: Capsule())
            .overlay {
                if !selected {
                    Capsule().strokeBorder(SU.borderHairlineInverse, lineWidth: 1)
                }
            }
            .contentShape(Capsule())
            .onTapGesture { onSelect?() }
            .animation(SUMotion.fast, value: selected)
    }
}
