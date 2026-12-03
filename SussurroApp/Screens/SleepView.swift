import SwiftUI

struct SleepView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ZStack {
            SU.maroon900
            VStack(alignment: .leading, spacing: 0) {
                SuIconButton(icon: .chevronDown, label: "Fechar", variant: .glass, size: .sm) { state.closeSleep() }
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()
                VStack(alignment: .leading, spacing: 28) {
                    SectionMarker(text: "soneca")
                    voiceText("A voz some ", emphasis: "devagar.", size: 34)
                    SUFlowLayout(spacing: 8) {
                        ForEach(Catalog.sleepOptions.indices, id: \.self) { i in
                            SuTag(title: Catalog.sleepOptions[i], selected: state.sleepPick == i) {
                                state.sleepPick = i
                            }
                        }
                    }
                    Text("O volume cai nos últimos dois minutos. A tela fica preta antes disso.")
                        .font(SUFont.bodySm())
                        .foregroundColor(SU.textVoiceMuted)
                        .frame(maxWidth: 280, alignment: .leading)
                }
                Spacer()

                SuButton(title: "Ativar", variant: .inverse, size: .lg, fullWidth: true) { state.confirmSleep() }
            }
            .padding(.horizontal, 26)
            .padding(.top, 59)
            .padding(.bottom, 44)
        }
        .ignoresSafeArea()
    }
}
