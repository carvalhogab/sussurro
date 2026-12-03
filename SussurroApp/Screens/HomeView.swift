import SwiftUI

struct HomeView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    SectionMarker(text: "quinta-feira")
                        .padding(.horizontal, 20)
                        .padding(.bottom, 12)
                        .padding(.top, 6)

                    hero

                    continueListening
                        .padding(.top, 32)

                    ctaCard
                        .padding(.horizontal, 20)
                        .padding(.top, 32)

                    seriesRail
                        .padding(.top, 32)

                    if state.showBonus {
                        bonusRail
                            .padding(.top, 32)
                    }

                    Text("Um episódio novo toda quinta. Bônus toda semana para assinantes.")
                        .font(SUFont.marker(14))
                        .foregroundColor(SU.textVoiceMuted)
                        .padding(.horizontal, 20)
                        .padding(.top, 34)
                }
                .padding(.bottom, 150)
            }
        }
        .background(SU.plum950)
    }

    private var header: some View {
        HStack {
            SUWordmark(color: SU.cream100, height: 26)
            Spacer()
            HStack(spacing: 4) {
                SuIconButton(icon: state.discreetIcon, label: "Modo discreto", variant: .glass, size: .sm) { state.toggleDiscreet() }
                SuIconButton(icon: .bell, label: "Avisos", variant: .glass, size: .sm) { state.toastWeek() }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 59)
        .padding(.bottom, 10)
    }

    private var hero: some View {
        Button { state.go(.episode) } label: {
            ZStack(alignment: .bottomLeading) {
                DriftingCover(name: "mouth-to-ear-portrait", blur: state.coverBlur)
                VeilBottom()
                VStack(alignment: .leading, spacing: 10) {
                    Text("Novo esta semana").pillEyebrow()
                    Text("Ela chega mais perto")
                        .font(SUFont.headline(30))
                        .foregroundColor(SU.cream100)
                    Text("14 min · Voz de Manuela")
                        .font(SUFont.bodySm())
                        .foregroundColor(SU.textVoiceMuted)
                    HStack(spacing: 10) {
                        SuButton(title: "Escutar", icon: .play, variant: .inverse, size: .md) { state.openPlayer() }
                        SuIconButton(icon: .bookmark, label: "Salvar", variant: .glass, size: .md) { state.toastSaved() }
                    }
                    .padding(.top, 4)
                }
                .padding(20)
            }
            .frame(height: 400)
            .clipShape(RoundedRectangle(cornerRadius: SURadius.photo, style: .continuous))
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
    }

    private var continueListening: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Continuar escutando")
                .font(SUFont.title(19))
                .foregroundColor(SU.cream100)
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(Catalog.continueListening, id: \.episode.id) { item in
                        Button { state.openPlayer() } label: {
                            VStack(alignment: .leading, spacing: 8) {
                                CoverImage(name: item.episode.image, blur: state.coverBlur)
                                    .frame(width: 152, height: 152)
                                    .clipShape(RoundedRectangle(cornerRadius: SURadius.photo, style: .continuous))
                                ZStack(alignment: .leading) {
                                    Capsule().fill(SU.borderHairlineInverse).frame(height: 2)
                                    Capsule().fill(SU.cream100).frame(width: 152 * CGFloat(item.progress), height: 2)
                                }
                                Text(item.episode.title)
                                    .font(SUFont.title(16))
                                    .foregroundColor(SU.cream100)
                                Text(item.remaining)
                                    .font(SUFont.micro())
                                    .foregroundColor(SU.textVoiceMuted)
                            }
                            .frame(width: 152, alignment: .leading)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private var ctaCard: some View {
        Button { state.go(.series) } label: {
            VStack(alignment: .leading, spacing: 18) {
                voiceText("Orgasmo não é chegada. ", emphasis: "É escuta.", size: 27)
                SuButton(title: "Ver a série", variant: .outlineInverse, size: .sm) { state.go(.series) }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(24)
            .padding(.vertical, 10)
            .background(SU.gradientCover)
            .clipShape(RoundedRectangle(cornerRadius: SURadius.lg, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    private var seriesRail: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .lastTextBaseline) {
                Text("Séries").font(SUFont.title(19)).foregroundColor(SU.cream100)
                Spacer()
                Text("Ver tudo").microLabel()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    seriesCard(Catalog.aoPeDoOuvido)
                    seriesCard(Catalog.historiasDeQuinta)
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private func seriesCard(_ series: Catalog.Series) -> some View {
        Button { state.go(.series) } label: {
            ZStack(alignment: .bottomLeading) {
                CoverImage(name: series.image, blur: state.coverBlur)
                VeilBottom()
                VStack(alignment: .leading, spacing: 0) {
                    Text(series.title).font(SUFont.title(19)).foregroundColor(SU.cream100)
                    Text("\(series.trackCount) faixas").font(SUFont.micro()).foregroundColor(SU.textVoiceMuted)
                }
                .padding(.leading, 16)
                .padding(.bottom, 14)
            }
            .frame(width: 250, height: 150)
            .clipShape(RoundedRectangle(cornerRadius: SURadius.photo, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    private var bonusRail: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                Text("Bônus dos assinantes").font(SUFont.title(19)).foregroundColor(SU.cream100)
                SuIcon(name: .lock, size: 14).foregroundColor(SU.textVoiceMuted)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
            HStack(spacing: 14) {
                ForEach(Catalog.bonusTracks) { ep in
                    Button { state.go(.paywall) } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            CoverImage(name: ep.image, blur: 6)
                                .overlay(Color(hex: 0x1D0D20, alpha: 0.35))
                                .frame(height: 120)
                                .frame(maxWidth: .infinity)
                                .clipShape(RoundedRectangle(cornerRadius: SURadius.photo, style: .continuous))
                            Text(ep.title).font(SUFont.title(16)).foregroundColor(SU.cream100)
                            Text(ep.durationLabel).font(SUFont.micro()).foregroundColor(SU.textVoiceMuted)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}
