import SwiftUI
struct RatesView: View {
    @State private var rates: [ExchangeRate] = []
    @State private var loading = false
    private let service = RatesService()
    var body: some View {
        NavigationStack {
            ZStack {
                FintechTheme.background.ignoresSafeArea()
                List(rates) { r in
                    HStack {
                        Text("\(r.base)/\(r.quote)").foregroundStyle(FintechTheme.textPrimary)
                        Spacer()
                        Text(String(format: "%.4f", r.rate)).foregroundStyle(FintechTheme.accent)
                    }.listRowBackground(FintechTheme.surface)
                }.scrollContentBackground(.hidden)
            }
            .navigationTitle("FX Pulse")
            .task { await reload() }
            .refreshable { await reload() }
        }.preferredColorScheme(.dark)
    }
    private func reload() async {
        loading = true
        defer { loading = false }
        rates = (try? await service.fetch()) ?? []
    }
}
