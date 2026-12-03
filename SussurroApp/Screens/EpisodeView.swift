import SwiftUI

struct EpisodeView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                header
                VStack(alignment: .leading, spacing: 22) {
                    HStack(spacing: 10) {
                        SuButton(title: "Escutar", icon: .play, variant: .inverse, size: .lg) { state.openPlayer() }
                        SuIconButton(icon: .bookmark, label: "Salvar", variant: .glass, size: .lg) { state.toastSaved() }
                        SuIconButton(icon: .arrowDownToLine, label: "Baixar", variant: .glass, size: .lg) { state.toastDown() }
                    }

                    SUFlowLayout(spacing: 8) {
                        SuTag(title: "Sussurro")
                        SuTag(title: "Toque lento")
                        SuTag(title: "Binaural")
                    }

                    Button { state.go(.series) } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Da série").microLabel()
                                Text("Ao pé do ouvido").font(SUFont.title(19)).foregroundColor(SU.cream100)
                            }
                            Spacer()
                            SuIcon(name: .chevronRight, size: 18).foregroundColor(SU.cream100)
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 16)
                        .background(SU.surfaceRaised, in: RoundedRectangle(cornerRadius: SURadius.lg, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: SURadius.lg, style: .continuous).strokeBorder(SU.borderHairlineInverse, lineWidth: 1))
                    }
                    .buttonStyle(.plain)

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Também com essa voz").microLabel()
                        HStack(spacing: 12) {
                            ForEach(Catalog.alsoWithThisVoice) { ep in
                                Button { state.openPlayer() } label: {
                                    VStack(alignment: .leading, spacing: 8) {
                                        CoverImage(name: ep.image, blur: state.coverBlur)
                                            .frame(height: 110)
                                            .frame(maxWidth: .infinity)
                                            .clipShape(RoundedRectangle(cornerRadius: SURadius.photo, style: .continuous))
                                        Text(ep.title).font(SUFont.title(16)).foregroundColor(SU.cream100)
                                        Text(ep.durationLabel).font(SUFont.micro()).foregroundColor(SU.textVoiceMuted)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 40)
            }
        }
        .background(SU.plum950)
        .ignoresSafeArea(edges: .top)
    }

    private var header: some View {
        ZStack(alignment: .bottomLeading) {
            CoverImage(name: "mouth-to-ear-portrait", blur: state.coverBlur)
                .frame(height: 360)
            VeilBottom()
            SuIconButton(icon: .chevronLeft, label: "Voltar", variant: .glass, size: .sm) { state.go(.home) }
                .padding(.leading, 16)
                .padding(.top, 59)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            VStack(alignment: .leading, spacing: 8) {
                SectionMarker(text: "episódio da semana")
                Text(state.nowPlaying.title).font(SUFont.headline(34)).foregroundColor(SU.cream100)
                Text("14 min · Voz de Manuela · Ao pé do ouvido").font(SUFont.bodySm()).foregroundColor(SU.textVoiceMuted)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 22)
        }
        .frame(height: 360)
    }
}
