import Foundation

struct ExchangeRate: Codable, Sendable, Identifiable {
    var id: String { base + quote }
    let base: String
    let quote: String
    let rate: Double
}

actor RatesService {
    func fetch(base: String = "EUR") async throws -> [ExchangeRate] {
        try await Task.sleep(nanoseconds: 400_000_000)
        return [
            ExchangeRate(base: base, quote: "GBP", rate: 0.86),
            ExchangeRate(base: base, quote: "USD", rate: 1.08),
            ExchangeRate(base: base, quote: "PLN", rate: 4.32),
            ExchangeRate(base: base, quote: "INR", rate: 90.12),
        ]
    }
}
