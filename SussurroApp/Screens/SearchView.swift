import SwiftUI

struct SearchView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    SUFlowLayout(spacing: 8) {
                        ForEach(Catalog.desires.indices, id: \.self) { i in
                            SuTag(title: Catalog.desires[i], selected: state.picked.contains(i)) {
                                state.toggleDesire(i)
                            }
                        }
                    }
                    .padding(.bottom, 26)

                    Text(state.searchCountLabel).microLabel().padding(.bottom, 12)

                    VStack(spacing: 0) {
                        ForEach(Catalog.searchResults, id: \.episode.id) { item in
                            Button {
                                item.episode.title == "Ela chega mais perto" ? state.go(.episode) : state.openPlayer()
                            } label: {
                                HStack(spacing: 14) {
                                    CoverImage(name: item.episode.image, blur: state.coverBlur)
                                        .frame(width: 64, height: 64)
                                        .clipShape(RoundedRectangle(cornerRadius: SURadius.md, style: .continuous))
                                    VStack(alignment: .leading, spacing: 0) {
                                        Text(item.episode.title).font(SUFont.title(17)).foregroundColor(SU.cream100)
                                        Text("\(item.episode.durationLabel) · \(item.episode.voice) · \(item.tag)")
                                            .font(SUFont.micro())
                                            .foregroundColor(SU.textVoiceMuted)
                                    }
                                    Spacer()
                                }
                                .padding(.vertical, 12)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 150)
            }
        }
        .background(SU.plum950)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 14) {
            voiceText("O que você quer ", emphasis: "ouvir?", size: 28)
            HStack(spacing: 10) {
                SuIcon(name: .search, size: 16).foregroundColor(SU.textVoiceMuted)
                Text("voz, série, humor").font(SUFont.body()).foregroundColor(SU.textVoiceMuted)
                Spacer()
            }
            .padding(.bottom, 10)
            .overlay(alignment: .bottom) {
                Rectangle().fill(SU.borderHairlineInverse).frame(height: 1)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 59)
        .padding(.bottom, 12)
    }
}
