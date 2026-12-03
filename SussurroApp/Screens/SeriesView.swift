import SwiftUI
import Foundation

struct SeriesView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                header
                VStack(alignment: .leading, spacing: 20) {
                    Text("Doze faixas gravadas a dois centímetros do microfone. Sem trilha, sem efeito — só a voz e o ar.")
                        .font(SUFont.bodySm())
                        .foregroundColor(SU.textVoiceMuted)
                        .frame(maxWidth: 330, alignment: .leading)

                    HStack(spacing: 10) {
                        SuButton(title: "Escutar tudo", icon: .play, variant: .inverse, size: .md) { state.openPlayer() }
                        SuButton(title: "Seguir série", variant: .outlineInverse, size: .md) { state.toastSaved() }
                    }

                    VStack(spacing: 0) {
                        ForEach(Array(Catalog.aoPeDoOuvidoTracks.enumerated()), id: \.element.id) { i, ep in
                            trackRow(index: i + 1, episode: ep)
                            if i < Catalog.aoPeDoOuvidoTracks.count - 1 {
                                Divider().overlay(SU.borderHairlineInverse)
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 22)
                .padding(.bottom, 40)
            }
        }
        .background(SU.plum950)
        .ignoresSafeArea(edges: .top)
    }

    private var header: some View {
        ZStack(alignment: .bottomLeading) {
            CoverImage(name: "lips-ear-profile", blur: state.coverBlur)
                .frame(height: 260)
            VeilBottom()
            SuIconButton(icon: .chevronLeft, label: "Voltar", variant: .glass, size: .sm) { state.go(.episode) }
                .padding(.leading, 16)
                .padding(.top, 59)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            VStack(alignment: .leading, spacing: 6) {
                SectionMarker(text: "série")
                Text("Ao pé do ouvido").font(SUFont.headline(32)).foregroundColor(SU.cream100)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)
        }
        .frame(height: 260)
    }

    private func trackRow(index: Int, episode: Episode) -> some View {
        Button {
            episode.locked ? state.go(.paywall) : state.openPlayer()
        } label: {
            HStack(spacing: 14) {
                Text(String(format: "%02d", index))
                    .font(SUFont.marker(15))
                    .foregroundColor(SU.textVoiceMuted)
                    .frame(width: 22, alignment: .leading)
                VStack(alignment: .leading, spacing: 0) {
                    Text(episode.title).font(SUFont.title(17)).foregroundColor(SU.cream100)
                    Text(episode.locked ? "\(episode.durationLabel) · bônus de assinante" : "\(episode.durationLabel) · \(episode.voice)")
                        .font(SUFont.micro())
                        .foregroundColor(SU.textVoiceMuted)
                }
                Spacer()
                SuIcon(name: episode.locked ? .lock : .play, size: 16).foregroundColor(SU.cream100)
            }
            .padding(.vertical, 14)
            .opacity(episode.locked ? 0.62 : 1)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
