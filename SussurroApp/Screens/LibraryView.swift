import SwiftUI

struct LibraryView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView(showsIndicators: false) {
                Group {
                    if state.libTab == 2 {
                        empty
                    } else {
                        list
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
        VStack(alignment: .leading, spacing: 16) {
            Text("Sua escuta").font(SUFont.headline(28)).foregroundColor(SU.cream100)
            HStack(spacing: 8) {
                ForEach(Catalog.libTabs.indices, id: \.self) { i in
                    SuTag(title: Catalog.libTabs[i], selected: state.libTab == i) {
                        state.libTab = i
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 59)
        .padding(.bottom, 12)
    }

    private var empty: some View {
        VStack(spacing: 10) {
            SuIcon(name: .arrowDownToLine, size: 20).foregroundColor(SU.textVoiceMuted)
            Text("Nada aqui ainda. A gente te avisa.")
                .font(SUFont.lede())
                .foregroundColor(SU.cream100)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 80)
    }

    private var list: some View {
        VStack(spacing: 0) {
            ForEach(Array(Catalog.library.enumerated()), id: \.element.episode.id) { i, item in
                Button {
                    i == 0 ? state.go(.episode) : state.openPlayer()
                } label: {
                    HStack(spacing: 14) {
                        CoverImage(name: item.episode.image, blur: state.coverBlur)
                            .frame(width: 60, height: 60)
                            .clipShape(RoundedRectangle(cornerRadius: SURadius.md, style: .continuous))
                        VStack(alignment: .leading, spacing: 0) {
                            Text(item.episode.title).font(SUFont.title(17)).foregroundColor(SU.cream100)
                            Text("\(item.episode.durationLabel) · \(item.status)")
                                .font(SUFont.micro())
                                .foregroundColor(SU.textVoiceMuted)
                        }
                        Spacer()
                        SuIcon(name: .play, size: 16).foregroundColor(SU.cream100)
                    }
                    .padding(.vertical, 12)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                if i < Catalog.library.count - 1 {
                    Divider().overlay(SU.borderHairlineInverse)
                }
            }
        }
    }
}
