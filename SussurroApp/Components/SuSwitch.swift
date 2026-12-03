import SwiftUI

/// On-dark toggle switch (components/forms/Switch.jsx, tone: voice).
struct SuSwitch: View {
    @Binding var isOn: Bool

    var body: some View {
        let track = isOn ? SU.cream100 : SU.borderHairlineInverse
        let knob = isOn ? SU.maroon900 : SU.cream100

        Capsule()
            .fill(track)
            .frame(width: 42, height: 24)
            .overlay(alignment: isOn ? .trailing : .leading) {
                Circle()
                    .fill(knob)
                    .frame(width: 18, height: 18)
                    .padding(3)
            }
            .contentShape(Capsule())
            .onTapGesture { isOn.toggle() }
            .animation(SUMotion.base, value: isOn)
    }
}
