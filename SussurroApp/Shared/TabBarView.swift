import SwiftUI

struct TabBarView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        HStack(spacing: 0) {
            tab(.discThree, "Início", .home)
            tab(.search, "Buscar", .search)
            tab(.bookmark, "Escuta", .library)
            tab(.userRound, "Você", .profile)
        }
        .padding(.top, 10)
        .frame(height: 88, alignment: .top)
        .frame(maxWidth: .infinity)
        .background(alignment: .top) {
            SU.plum950
                .overlay(alignment: .top) { Rectangle().fill(SU.borderHairlineInverse).frame(height: 1) }
                .ignoresSafeArea(edges: .bottom)
        }
    }

    private func tab(_ icon: SuIconName, _ label: String, _ screen: Screen) -> some View {
        let active = state.screen == screen
        return Button { state.go(screen) } label: {
            VStack(spacing: 5) {
                SuIcon(name: icon, size: 20)
                Text(label).microLabel(active ? SU.cream100 : SU.cream100.opacity(0.5))
            }
            .foregroundColor(active ? SU.cream100 : SU.cream100.opacity(0.5))
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}
