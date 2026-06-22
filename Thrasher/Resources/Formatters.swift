import Foundation

enum Format {
    static let currency: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.maximumFractionDigits = 0
        return f
    }()

    static func price(_ value: Double) -> String {
        currency.string(from: NSNumber(value: value)) ?? "$\(Int(value))"
    }

    static func markup(_ fraction: Double) -> String {
        let pct = Int((fraction * 100).rounded())
        return pct >= 0 ? "+\(pct)% over MSRP" : "\(pct)% under MSRP"
    }

    static func relative(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}
