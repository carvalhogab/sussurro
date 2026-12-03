import SwiftUI

/// The recurring interpuncted section marker — the brand's quietest
/// typographic device (components/core/SectionMarker.jsx). Renders
/// "· {text} ·" in the marker (italic light serif) role. The app only
/// ever uses `tone: voice`.
struct SectionMarker: View {
    var text: String
    var bare: Bool = false

    var body: some View {
        Text(bare ? text : "· \(text) ·")
            .font(SUFont.marker(14))
            .tracking(SUTracking.marker(14))
            .foregroundColor(SU.textVoiceMuted)
            .fixedSize()
    }
}
