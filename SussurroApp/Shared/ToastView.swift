import SwiftUI

struct ToastView: View {
    var text: String

    var body: some View {
        HStack(spacing: 10) {
            Circle().fill(SU.terracotta500).frame(width: 6, height: 6)
            Text(text).font(SUFont.bodySm()).foregroundColor(SU.cream100)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 12)
        .background(SU.plum950, in: Capsule())
        .overlay(Capsule().strokeBorder(SU.borderHairlineInverse, lineWidth: 1))
        .shadow(color: SU.shadowLg, radius: 30, y: 14)
        .padding(.horizontal, 24)
        .transition(.opacity.combined(with: .move(edge: .bottom)))
    }
}
