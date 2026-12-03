import SwiftUI

/// Composes the whole app exactly like the prototype's canvas: one flat
/// `screen` value swaps the visible content, while the tab bar, mini
/// player and toast are independent overlays computed from that same
/// screen (see AppState.showTabs / showMini and the `<sc-if>` siblings in
/// Sussurro App.dc.html).
struct RootView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ZStack(alignment: .bottom) {
            screenContent

            if state.showMini {
                MiniPlayerView()
                    .padding(.bottom, 92)
            }
            if state.showTabs {
                TabBarView()
            }
            if let toast = state.toast {
                ToastView(text: toast)
                    .padding(.bottom, 150)
                    .animation(SUMotion.base, value: state.toast)
            }
        }
        .ignoresSafeArea()
        .preferredColorScheme(.dark)
        .animation(SUMotion.base, value: state.screen)
    }

    @ViewBuilder
    private var screenContent: some View {
        switch state.screen {
        case .onboarding: OnboardingView()
        case .paywall: PaywallView()
        case .player: PlayerView()
        case .sleep: SleepView()
        case .home: HomeView()
        case .search: SearchView()
        case .library: LibraryView()
        case .profile: ProfileView()
        case .episode: EpisodeView()
        case .series: SeriesView()
        }
    }
}
