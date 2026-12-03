import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ZStack {
            SU.plum950
            DriftingCover(name: "lips-ear-profile", duration: 22)
                .opacity(0.5)
            OnboardingVeil()

            VStack {
                Spacer()
                VStack(alignment: .leading, spacing: SUSpace.s24) {
                    dots
                    step
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 48)
            }
        }
        .ignoresSafeArea()
    }

    private var dots: some View {
        HStack(spacing: 6) {
            ForEach(0..<3) { i in
                Capsule()
                    .fill(state.ob >= i ? SU.cream100 : SU.cream100.opacity(0.3))
                    .frame(width: 26, height: 2)
            }
        }
    }

    @ViewBuilder
    private var step: some View {
        switch state.ob {
        case 0: stepAge
        case 1: stepDesires
        default: stepProximity
        }
    }

    private var stepAge: some View {
        VStack(alignment: .leading, spacing: 20) {
            SUWordmark(color: SU.cream100, height: 44)
            voiceText("Uma voz baixinha, ", emphasis: "só para você.", size: 34)
                .frame(maxWidth: 290, alignment: .leading)
            Text("Conteúdo para maiores de 18 anos.")
                .font(SUFont.bodySm())
                .foregroundColor(SU.textVoiceMuted)
                .frame(maxWidth: 280, alignment: .leading)
            VStack(spacing: 10) {
                SuButton(title: "Tenho 18 anos ou mais", variant: .inverse, size: .lg, fullWidth: true) { state.obNext() }
                SuButton(title: "Agora não", variant: .outlineInverse, size: .md, fullWidth: true) { state.obNext() }
            }
        }
    }

    private var stepDesires: some View {
        VStack(alignment: .leading, spacing: 20) {
            SectionMarker(text: "o que te chama hoje")
            voiceText("A escuta começa ", emphasis: "por aqui.", size: 32)
                .frame(maxWidth: 300, alignment: .leading)
            SUFlowLayout(spacing: 8) {
                ForEach(Catalog.desires.indices, id: \.self) { i in
                    SuTag(title: Catalog.desires[i], selected: state.picked.contains(i)) {
                        state.toggleDesire(i)
                    }
                }
            }
            SuButton(title: "Continuar", variant: .inverse, size: .lg, fullWidth: true) { state.obNext() }
        }
    }

    private var stepProximity: some View {
        VStack(alignment: .leading, spacing: 20) {
            SectionMarker(text: "proximidade")
            voiceText("Quão perto você ", emphasis: "quer a voz.", size: 32)
                .frame(maxWidth: 300, alignment: .leading)
            VStack(spacing: 12) {
                ProximitySlider(value: $state.prox)
                HStack {
                    Text("longe").microLabel()
                    Spacer()
                    Text("ao pé do ouvido").microLabel()
                }
            }
            Text(state.proxLabel)
                .font(SUFont.marker(15))
                .foregroundColor(SU.cream100)
            SuButton(title: "Pronto", variant: .inverse, size: .lg, fullWidth: true) { state.obNext() }
        }
    }
}

/// The proximity ("whisper intensity") drag slider shared by Onboarding and the Player.
struct ProximitySlider: View {
    @Binding var value: Double
    var knobSize: CGFloat = 18

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(SU.borderHairlineInverse)
                    .frame(height: 2)
                Capsule()
                    .fill(SU.cream100)
                    .frame(width: geo.size.width * CGFloat(value), height: 2)
                Circle()
                    .fill(SU.cream100)
                    .frame(width: knobSize, height: knobSize)
                    .shadow(color: SU.shadowMd, radius: 8, y: 4)
                    .offset(x: geo.size.width * CGFloat(value) - knobSize / 2)
            }
            .frame(height: knobSize)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { drag in
                        value = Double(min(1, max(0, drag.location.x / geo.size.width)))
                    }
            )
        }
        .frame(height: 44)
    }
}
