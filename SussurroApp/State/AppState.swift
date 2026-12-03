import SwiftUI
import Combine
import Foundation

enum Screen: Equatable {
    case onboarding, paywall, home, search, library, profile, episode, series, player, sleep
}

enum Plan: Equatable { case anual, mensal }

/// Mirrors the prototype's single `Component` state machine 1:1 (see the
/// `<script data-dc-script>` block in Sussurro App.dc.html) — one flat
/// `screen` value switches the whole visible region; the tab bar, mini
/// player and toast are separate overlays computed from that same screen.
@MainActor
final class AppState: ObservableObject {
    @Published var screen: Screen = .home

    // Playback
    @Published var playing = true
    @Published var pos: Double = 214
    @Published var dur: Double = 840
    @Published var nowPlaying: Episode = Catalog.elaChegaMaisPerto

    // Proximity ("whisper intensity")
    @Published var prox: Double = 0.62

    // Privacy / settings
    @Published var discreet = false
    @Published var lockOn = true
    @Published var hideOn = false
    @Published var wifiOn = true

    // Paywall
    @Published var plan: Plan = .anual

    // Onboarding
    @Published var ob = 0
    @Published var picked: Set<Int> = [0, 2]

    // Library
    @Published var libTab = 0

    // Sleep timer
    @Published var sleepPick = 1
    @Published var sleepOn = false

    // Toast
    @Published var toast: String?

    /// Whether the bonus rail shows on Home (`showBonus` canvas prop, default true).
    let showBonus = true

    private var toastTask: Task<Void, Never>?
    private var playbackTask: Task<Void, Never>?

    init() {
        playbackTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                guard let self else { return }
                if self.playing {
                    self.pos = (self.pos + 4).truncatingRemainder(dividingBy: self.dur)
                }
            }
        }
    }

    deinit {
        toastTask?.cancel()
        playbackTask?.cancel()
    }

    // MARK: - Derived state

    var progress: Double { dur > 0 ? pos / dur : 0 }

    var posLabel: String { Self.format(pos) }
    var remLabel: String { "-" + Self.format(max(0, dur - pos)) }

    var proxLabel: String {
        switch prox {
        case ..<0.25: return "Do outro lado do quarto"
        case ..<0.55: return "Ao seu lado"
        case ..<0.85: return "Ao pé do ouvido"
        default: return "Encostado"
        }
    }

    /// Blur radius applied to cover art when Modo discreto is on.
    var coverBlur: CGFloat { discreet ? 14 : 0 }
    var discreetIcon: SuIconName { discreet ? .eyeOff : .moon }

    var isTabScreen: Bool {
        [.home, .search, .library, .profile].contains(screen)
    }
    var showTabs: Bool { isTabScreen || screen == .episode || screen == .series }
    var showMini: Bool { (isTabScreen && screen != .profile) || screen == .series }

    var searchCountLabel: String {
        let n = picked.isEmpty ? 62 : 24 - picked.count * 3
        return "\(n) faixas"
    }

    var sleepLabel: String { sleepOn ? Catalog.sleepOptions[sleepPick] : "Desligada" }

    static func format(_ seconds: Double) -> String {
        let s = max(0, Int(seconds))
        return "\(s / 60):\(String(format: "%02d", s % 60))"
    }

    // MARK: - Navigation

    func go(_ screen: Screen) { self.screen = screen }

    func openPlayer() {
        screen = .player
        playing = true
    }
    func closePlayer() { screen = .home }
    func closeSleep() { screen = .player }
    func confirmSleep() {
        sleepOn = true
        screen = .player
        say("Soneca em \(Catalog.sleepOptions[sleepPick]).")
    }
    func restart() {
        screen = .onboarding
        ob = 0
    }

    // MARK: - Onboarding

    func obNext() {
        if ob < 2 {
            ob += 1
        } else {
            screen = .paywall
        }
    }
    func toggleDesire(_ index: Int) {
        if picked.contains(index) { picked.remove(index) } else { picked.insert(index) }
    }

    // MARK: - Paywall

    func pickPlan(_ p: Plan) { plan = p }
    func startTrial() {
        screen = .home
        say("Sete dias começam agora.")
    }
    func dismissPaywall() { screen = .home }

    // MARK: - Player transport

    func togglePlay() { playing.toggle() }
    func back15() { pos = max(0, pos - 15) }
    func fwd15() { pos = min(dur, pos + 15) }
    func seek(toFraction f: Double) { pos = (min(1, max(0, f))) * dur }

    // MARK: - Toggles & toasts

    func toggleDiscreet() {
        discreet.toggle()
        say(discreet ? "Modo discreto ativado." : "Modo discreto desligado.")
    }
    func toastSaved() { say("Salvo na sua escuta.") }
    func toastDown() { say("Baixando. Dá para ouvir offline.") }
    func toastWeek() { say("A gente te avisa toda quinta, 21h.") }

    func say(_ message: String) {
        toast = message
        toastTask?.cancel()
        toastTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 2_200_000_000)
            guard let self, !Task.isCancelled else { return }
            self.toast = nil
        }
    }
}
