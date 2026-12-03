import SwiftUI

struct MiniPlayerView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        Button { state.openPlayer() } label: {
            HStack(spacing: 12) {
                CoverImage(name: state.nowPlaying.image, blur: state.coverBlur)
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
                VStack(alignment: .leading, spacing: 0) {
                    Text(state.nowPlaying.title)
                        .font(SUFont.bodySm())
                        .foregroundColor(SU.cream100)
                        .lineLimit(1)
                    Text("\(state.posLabel) · \(state.nowPlaying.voice)")
                        .font(SUFont.micro())
                        .foregroundColor(SU.textVoiceMuted)
                }
                Spacer(minLength: 0)
                SuIconButton(icon: state.playing ? .pause : .play, label: "Tocar", variant: .glass, size: .sm) {
                    state.togglePlay()
                }
            }
            .padding(.leading, 8)
            .padding(.trailing, 12)
            .padding(.vertical, 8)
            .background(Color(hex: 0x4A1114, alpha: 0.72), in: Capsule())
            .background(.ultraThinMaterial, in: Capsule())
            .overlay(Capsule().strokeBorder(SU.borderHairlineInverse, lineWidth: 1))
            .shadow(color: SU.shadowLg, radius: 24, y: 12)
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 12)
    }
}
