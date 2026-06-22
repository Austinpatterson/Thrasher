import Foundation
import CoreLocation

// MARK: - Bottle

/// A target bourbon (or other allocated spirit) that the app tracks.
struct Bottle: Identifiable, Hashable, Codable {
    let id: UUID
    var name: String
    var distillery: String
    var proof: Double?
    /// Approximate suggested retail price, used to flag markups.
    var msrp: Double?
    var category: Category
    var imageSystemName: String

    enum Category: String, Codable, CaseIterable, Identifiable {
        case bourbon = "Bourbon"
        case rye = "Rye"
        case scotch = "Scotch"
        case tequila = "Tequila"
        case other = "Other"

        var id: String { rawValue }
    }

    init(
        id: UUID = UUID(),
        name: String,
        distillery: String,
        proof: Double? = nil,
        msrp: Double? = nil,
        category: Category = .bourbon,
        imageSystemName: String = "drop.fill"
    ) {
        self.id = id
        self.name = name
        self.distillery = distillery
        self.proof = proof
        self.msrp = msrp
        self.category = category
        self.imageSystemName = imageSystemName
    }
}

// MARK: - Store

/// A retailer where a bottle might be found.
struct Store: Identifiable, Hashable, Codable {
    let id: UUID
    var name: String
    var address: String
    var city: String
    var latitude: Double
    var longitude: Double
    var phone: String?

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    init(
        id: UUID = UUID(),
        name: String,
        address: String,
        city: String,
        latitude: Double,
        longitude: Double,
        phone: String? = nil
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.city = city
        self.latitude = latitude
        self.longitude = longitude
        self.phone = phone
    }
}

extension CLLocationCoordinate2D: @retroactive Equatable, @retroactive Hashable {
    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(latitude)
        hasher.combine(longitude)
    }
}

// MARK: - Sighting

/// A single piece of intel about a bottle being available somewhere — the core
/// unit the AI scanner produces from reviews, posts, and tips.
struct Sighting: Identifiable, Hashable, Codable {
    let id: UUID
    var bottle: Bottle
    var store: Store
    var price: Double
    var spottedAt: Date
    /// Where the intel came from (e.g. "Google Review", "Yelp", "Community Tip").
    var source: Source
    /// Free-text excerpt that triggered the sighting, when available.
    var excerpt: String?
    var confidence: Confidence

    enum Source: String, Codable, CaseIterable {
        case googleReview = "Google Review"
        case yelp = "Yelp"
        case communityTip = "Community Tip"
        case storePost = "Store Post"

        var systemImage: String {
            switch self {
            case .googleReview: return "magnifyingglass.circle.fill"
            case .yelp: return "star.bubble.fill"
            case .communityTip: return "person.2.fill"
            case .storePost: return "megaphone.fill"
            }
        }
    }

    enum Confidence: String, Codable, CaseIterable {
        case high = "High"
        case medium = "Medium"
        case low = "Low"

        var colorName: String {
            switch self {
            case .high: return "green"
            case .medium: return "yellow"
            case .low: return "orange"
            }
        }
    }

    /// Markup over MSRP as a fraction (e.g. 0.5 == 50% over MSRP). Nil when MSRP unknown.
    var markup: Double? {
        guard let msrp = bottle.msrp, msrp > 0 else { return nil }
        return (price - msrp) / msrp
    }

    init(
        id: UUID = UUID(),
        bottle: Bottle,
        store: Store,
        price: Double,
        spottedAt: Date,
        source: Source,
        excerpt: String? = nil,
        confidence: Confidence = .medium
    ) {
        self.id = id
        self.bottle = bottle
        self.store = store
        self.price = price
        self.spottedAt = spottedAt
        self.source = source
        self.excerpt = excerpt
        self.confidence = confidence
    }
}
