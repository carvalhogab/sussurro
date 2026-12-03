import SwiftUI

struct PaywallView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        ZStack {
            SU.gradientCover
                .ignoresSafeArea()
            // Plain ScrollView, not pinned/flex-spaced — SwiftUI's ScrollView
            // quietly re-adds its own safe-area content inset even inside an
            // ignoresSafeArea() ancestor unless the ScrollView itself also
            // ignores it, which was producing a dead black band up top.
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 22) {
                        SUWordmark(color: SU.cream100, height: 38, tagline: true)
                        voiceText("Prazer também se aprende. A gente te guia, ", emphasis: "sussurrando.", size: 30)
                            .padding(.top, 14)
                        VStack(alignment: .leading, spacing: 10) {
                            featureLine(.headphones, "Um episódio novo toda quinta")
                            featureLine(.sparkles, "Bônus semanal só de assinante")
                            featureLine(.moon, "Modo discreto e download offline")
                        }
                    }
                    .padding(.top, 64)

                    VStack(spacing: 12) {
                        HStack(spacing: 10) {
                            planCard(title: "Anual", price: "R$ 16,90", suffix: " /mês", plan: .anual)
                            planCard(title: "Mensal", price: "R$ 24,90", suffix: nil, plan: .mensal)
                        }
                        SuButton(title: "Teste Grátis", variant: .inverse, size: .lg, fullWidth: true) { state.startTrial() }
                        Text("Sete dias por conta da casa.")
                            .font(SUFont.marker(14))
                            .foregroundColor(SU.cream100)
                            .frame(maxWidth: .infinity, alignment: .center)
                        SuButton(title: "Agora não", variant: .outlineInverse, size: .md, fullWidth: true) { state.dismissPaywall() }
                    }
                    .padding(.top, 40)
                    .padding(.bottom, 44)
                }
                .padding(.horizontal, 26)
            }
            .ignoresSafeArea()
        }
    }

    private func featureLine(_ icon: SuIconName, _ text: String) -> some View {
        HStack(spacing: 10) {
            SuIcon(name: icon, size: 16)
            Text(text).font(SUFont.bodySm())
        }
        .foregroundColor(SU.cream100)
    }

    private func planCard(title: String, price: String, suffix: String?, plan: Plan) -> some View {
        let selected = state.plan == plan
        return VStack(alignment: .leading, spacing: 4) {
            Text(title).microLabel()
            Text(price).font(SUFont.title()).foregroundColor(SU.cream100)
                + Text(suffix ?? "").font(SUFont.micro()).foregroundColor(SU.textVoiceMuted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(selected ? SU.surfaceGlass : .clear, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(selected ? SU.cream100 : SU.borderHairlineInverse, lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .onTapGesture { state.pickPlan(plan) }
        .animation(SUMotion.fast, value: state.plan)
    }
}
