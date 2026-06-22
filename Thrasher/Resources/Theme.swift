import SwiftUI

extension Color {
    /// Warm amber/bourbon tone used as the app accent.
    static let brandAmber = Color(red: 0.78, green: 0.49, blue: 0.16)
    static let brandDeep = Color(red: 0.20, green: 0.10, blue: 0.04)

    static func confidence(_ confidence: Sighting.Confidence) -> Color {
        switch confidence {
        case .high: return .green
        case .medium: return .yellow
        case .low: return .orange
        }
    }

    /// Color-codes a markup fraction: green when at/under MSRP, escalating to red.
    static func markup(_ fraction: Double?) -> Color {
        guard let fraction else { return .secondary }
        switch fraction {
        case ..<0.10: return .green
        case ..<0.50: return .orange
        default: return .red
        }
    }
}
