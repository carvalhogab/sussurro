import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ZStack(alignment: .top) {
            SU.plum950

            GeometryReader { geo in
                DriftingCover(name: "mouth-to-ear-wide", blur: state.coverBlur, duration: 26)
                    .frame(width: geo.size.width, height: geo.size.height * 0.6)
                    .opacity(0.42)
            }
            SU.gradientVeilRadial
            LinearGradient(
                stops: [
                    .init(color: SU.plum950, location: 0.30),
                    .init(color: SU.plum950.opacity(0.2), location: 1),
                ],
                startPoint: .bottom, endPoint: .top
            )

            VStack(spacing: 0) {
                topBar
                Spacer()
                content
            }
        }
        .ignoresSafeArea()
    }

    private var topBar: some View {
        HStack {
            SuIconButton(icon: .chevronDown, label: "Fechar", variant: .glass, size: .sm) { state.closePlayer() }
            Spacer()
            SectionMarker(text: "ao pé do ouvido")
            Spacer()
            SuIconButton(icon: .ellipsis, label: "Mais", variant: .glass, size: .sm) { state.toastSaved() }
        }
        .padding(.horizontal, 16)
        .padding(.top, 59)
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 20) {
            WaveformView(progress: state.progress, playing: state.playing)
                .frame(maxWidth: .infinity)

            VStack(alignment: .leading, spacing: 6) {
                Text(state.nowPlaying.title)
                    .font(SUFont.headline(32))
                    .foregroundColor(SU.cream100)
                Text("Voz de \(state.nowPlaying.voice) · Ao pé do ouvido")
                    .font(SUFont.bodySm())
                    .foregroundColor(SU.textVoiceMuted)
            }

            VStack(spacing: 6) {
                SeekBar(fraction: state.progress) { f in state.seek(toFraction: f) }
                HStack {
                    Text(state.posLabel).microLabel()
                    Spacer()
                    Text(state.remLabel).microLabel()
                }
            }

            HStack(spacing: 26) {
                Spacer()
                SuIconButton(icon: .back15, label: "Voltar 15s", variant: .glass, size: .md) { state.back15() }
                SuIconButton(icon: state.playing ? .pause : .play, label: "Tocar", variant: .inverse, size: .lg) { state.togglePlay() }
                SuIconButton(icon: .forward15, label: "Avançar 15s", variant: .glass, size: .md) { state.fwd15() }
                Spacer()
            }

            VStack(spacing: 8) {
                HStack {
                    Text("Proximidade").microLabel()
                    Spacer()
                    Text(state.proxLabel).font(SUFont.marker(14)).foregroundColor(SU.cream100)
                }
                ProximitySlider(value: $state.prox, knobSize: 16)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .glassPanel()

            HStack {
                SuIconButton(icon: state.discreetIcon, label: "Modo discreto", variant: .glass, size: .sm) { state.toggleDiscreet() }
                Spacer()
                SuIconButton(icon: .timer, label: "Soneca", variant: .glass, size: .sm) { state.go(.sleep) }
                Spacer()
                SuIconButton(icon: .bookmark, label: "Salvar", variant: .glass, size: .sm) { state.toastSaved() }
                Spacer()
                SuIconButton(icon: .arrowDownToLine, label: "Baixar", variant: .glass, size: .sm) { state.toastDown() }
            }
            .padding(.horizontal, 4)
        }
        .padding(.horizontal, 26)
        .padding(.bottom, 30)
    }
}

/// The player's scrub bar — a hairline track with a draggable knob.
struct SeekBar: View {
    var fraction: Double
    var onSeek: (Double) -> Void

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Rectangle().fill(SU.borderHairlineInverse).frame(height: 2)
                Rectangle().fill(SU.cream100).frame(width: geo.size.width * CGFloat(fraction), height: 2)
                Circle().fill(SU.cream100).frame(width: 10, height: 10)
                    .offset(x: geo.size.width * CGFloat(fraction) - 5)
            }
            .frame(height: 24)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0).onChanged { drag in
                    onSeek(Double(min(1, max(0, drag.location.x / geo.size.width))))
                }
            )
        }
        .frame(height: 24)
    }
}
