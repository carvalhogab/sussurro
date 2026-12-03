import Foundation

/// Mock catalog content — mirrors the fixed episode/series copy baked into
/// the prototype's markup (there is no backend in this handoff; see chat1.md).
struct Episode: Identifiable, Hashable {
    let id: String
    let title: String
    let minutes: Int
    let voice: String
    let image: String
    var locked: Bool = false

    var durationLabel: String { "\(minutes) min" }
}

enum Catalog {
    static let elaChegaMaisPerto = Episode(id: "ela-chega-mais-perto", title: "Ela chega mais perto", minutes: 14, voice: "Manuela", image: "mouth-to-ear-portrait")
    static let maosFrias = Episode(id: "maos-frias", title: "Mãos frias, boca quente", minutes: 12, voice: "Manuela", image: "cherry-compote")
    static let banhoDemorado = Episode(id: "banho-demorado", title: "Banho demorado", minutes: 18, voice: "Iara", image: "cherry-mouth")
    static let sussurroTresTempos = Episode(id: "sussurro-tres-tempos", title: "Sussurro em três tempos", minutes: 9, voice: "assinante", image: "cherry-compote", locked: true)
    static let elevadorPara = Episode(id: "elevador-para", title: "O elevador para", minutes: 11, voice: "Rafa", image: "cherry-mouth-wide", locked: true)
    static let respiracaoGuiada = Episode(id: "respiracao-guiada", title: "Respiração guiada", minutes: 22, voice: "Teto", image: "pomegranate-seeds")
    static let diarioDeUmaQuinta = Episode(id: "diario-quinta", title: "Diário de uma quinta", minutes: 16, voice: "assinante", image: "mouth-to-ear-wide", locked: true)

    static let aoPeDoOuvidoTracks: [Episode] = [
        elaChegaMaisPerto, maosFrias, banhoDemorado, sussurroTresTempos, elevadorPara,
    ]

    static let bonusTracks: [Episode] = [sussurroTresTempos, diarioDeUmaQuinta]

    static let alsoWithThisVoice: [Episode] = [banhoDemorado, elevadorPara]

    static let continueListening: [(episode: Episode, progress: Double, remaining: String)] = [
        (banhoDemorado, 0.64, "faltam 7 min"),
        (respiracaoGuiada, 0.28, "faltam 15 min"),
        (Episode(id: "elevador-crop", title: "O elevador para", minutes: 11, voice: "Rafa", image: "mouth-to-ear-crop"), 0.82, "faltam 2 min"),
    ]

    static let searchResults: [(episode: Episode, tag: String)] = [
        (Episode(id: "ela-crop", title: "Ela chega mais perto", minutes: 14, voice: "Manuela", image: "mouth-to-ear-crop"), "sussurro"),
        (Episode(id: "banho-search", title: "Banho demorado", minutes: 18, voice: "Iara", image: "cherry-mouth"), "toque lento"),
        (Episode(id: "respiracao-search", title: "Respiração guiada", minutes: 22, voice: "Teto", image: "pomegranate-seeds"), "para dormir"),
        (Episode(id: "elevador-search", title: "O elevador para", minutes: 11, voice: "Rafa", image: "cherry-mouth-wide"), "história"),
    ]

    static let library: [(episode: Episode, status: String)] = [
        (Episode(id: "ela-lib", title: "Ela chega mais perto", minutes: 14, voice: "", image: "mouth-to-ear-portrait"), "salvo ontem"),
        (Episode(id: "maos-lib", title: "Mãos frias, boca quente", minutes: 12, voice: "", image: "cherry-compote"), "baixado"),
        (Episode(id: "resp-lib", title: "Respiração guiada", minutes: 22, voice: "", image: "pomegranate-seeds"), "baixado"),
        (Episode(id: "banho-lib", title: "Banho demorado", minutes: 18, voice: "", image: "cherry-mouth"), "64% ouvido"),
    ]

    struct Series: Identifiable {
        let id: String
        let title: String
        let trackCount: Int
        let image: String
    }
    static let aoPeDoOuvido = Series(id: "ao-pe-do-ouvido", title: "Ao pé do ouvido", trackCount: 12, image: "lips-ear-profile")
    static let historiasDeQuinta = Series(id: "historias-de-quinta", title: "Histórias de quinta", trackCount: 8, image: "cherry-mouth-wide")

    static let desires = ["Sussurro", "História", "Toque lento", "Respiração", "Voz feminina", "Voz masculina", "Para dormir", "Sem palavras"]
    static let libTabs = ["Salvos", "Baixados", "Histórico"]
    static let sleepOptions = ["15 min", "30 min", "45 min", "Fim do episódio"]

    /// Bar heights for the player's breathing waveform (BAR_H in the prototype script).
    static let waveformBarHeights: [CGFloat] = [
        14, 26, 42, 20, 58, 34, 66, 28, 48, 72, 38, 22, 54, 80, 30, 46, 62, 24, 70, 36,
        52, 18, 64, 40, 76, 28, 44, 58, 32, 68, 22, 50, 38, 60, 26, 74, 34, 20, 56, 42,
    ]
}
