import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                Text("Oi, Bia")
                    .font(SUFont.headline(28))
                    .foregroundColor(SU.cream100)
                    .padding(.top, 14)
                    .padding(.bottom, 22)

                planCard
                    .padding(.bottom, 26)

                Text("Privacidade").microLabel().padding(.bottom, 6)
                VStack(spacing: 2) {
                    settingRow(title: "Modo discreto", detail: "As capas ficam desfocadas e o app abre na tela de dormir.", isOn: $state.discreet)
                    settingRow(title: "Bloqueio ao abrir", detail: "Face ID toda vez.", isOn: $state.lockOn)
                    settingRow(title: "Esconder na tela de bloqueio", detail: "Sem título, sem capa nos controles.", isOn: $state.hideOn)
                }
                .padding(.bottom, 26)

                Text("Escuta").microLabel().padding(.bottom, 6)
                VStack(spacing: 0) {
                    navRow(title: "Soneca", value: state.sleepLabel) { state.go(.sleep) }
                    valueRow(title: "Proximidade padrão", value: state.proxLabel)
                    HStack {
                        Text("Baixar só no wi-fi").font(SUFont.body()).foregroundColor(SU.cream100)
                        Spacer()
                        SuSwitch(isOn: $state.wifiOn)
                    }
                    .padding(.vertical, 16)
                    .overlay(alignment: .bottom) { Rectangle().fill(SU.borderHairlineInverse).frame(height: 1) }
                    navRow(title: "Aviso de quinta", value: "21h", last: true) { state.toastWeek() }
                }

                Text("Conteúdo para maiores de 18 anos.")
                    .font(SUFont.micro())
                    .foregroundColor(SU.textVoiceMuted)
                    .padding(.top, 26)

                SuButton(title: "Rever a abertura", variant: .outlineInverse, size: .sm) { state.restart() }
                    .padding(.top, 14)
            }
            .padding(.horizontal, 20)
            .padding(.top, 59)
            .padding(.bottom, 150)
        }
        .background(SU.plum950)
    }

    private var planCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Seu plano").microLabel()
            Text("Teste grátis · 4 dias restantes")
                .font(SUFont.title(20))
                .foregroundColor(SU.cream100)
                .padding(.top, 6)
                .padding(.bottom, 12)
            SuButton(title: "Ver planos", variant: .inverse, size: .sm) { state.go(.paywall) }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(SU.gradientMerch, in: RoundedRectangle(cornerRadius: SURadius.lg, style: .continuous))
    }

    private func settingRow(title: String, detail: String, isOn: Binding<Bool>) -> some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(SUFont.body()).foregroundColor(SU.cream100)
                Text(detail).font(SUFont.micro()).foregroundColor(SU.textVoiceMuted)
                    .frame(maxWidth: 230, alignment: .leading)
            }
            Spacer()
            SuSwitch(isOn: isOn)
        }
        .padding(.vertical, 16)
        .overlay(alignment: .bottom) { Rectangle().fill(SU.borderHairlineInverse).frame(height: 1) }
    }

    private func navRow(title: String, value: String, last: Bool = false, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(title).font(SUFont.body()).foregroundColor(SU.cream100)
                Spacer()
                Text(value).font(SUFont.bodySm()).foregroundColor(SU.textVoiceMuted)
            }
            .padding(.vertical, 16)
            .overlay(alignment: .bottom) {
                if !last {
                    Rectangle().fill(SU.borderHairlineInverse).frame(height: 1)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func valueRow(title: String, value: String) -> some View {
        HStack {
            Text(title).font(SUFont.body()).foregroundColor(SU.cream100)
            Spacer()
            Text(value).font(SUFont.bodySm()).foregroundColor(SU.textVoiceMuted)
        }
        .padding(.vertical, 16)
        .overlay(alignment: .bottom) { Rectangle().fill(SU.borderHairlineInverse).frame(height: 1) }
    }
}
