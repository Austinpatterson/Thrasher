import Foundation

/// Mock intel used to drive the app before a real backend is wired up.
/// Mirrors what the AI scanner would surface from reviews and community tips.
enum SampleData {

    // MARK: Bottles

    static let staggJr = Bottle(
        name: "Stagg Jr.",
        distillery: "Buffalo Trace",
        proof: 130.9,
        msrp: 59.99,
        category: .bourbon,
        imageSystemName: "flame.fill"
    )

    static let blantons = Bottle(
        name: "Blanton's Single Barrel",
        distillery: "Buffalo Trace",
        proof: 93,
        msrp: 64.99,
        category: .bourbon,
        imageSystemName: "trophy.fill"
    )

    static let eagleRare = Bottle(
        name: "Eagle Rare 10 Year",
        distillery: "Buffalo Trace",
        proof: 90,
        msrp: 39.99,
        category: .bourbon,
        imageSystemName: "bird.fill"
    )

    static let weller12 = Bottle(
        name: "W.L. Weller 12 Year",
        distillery: "Buffalo Trace",
        proof: 90,
        msrp: 49.99,
        category: .bourbon,
        imageSystemName: "drop.fill"
    )

    static let eh10 = Bottle(
        name: "E.H. Taylor Small Batch",
        distillery: "Buffalo Trace",
        proof: 100,
        msrp: 49.99,
        category: .bourbon,
        imageSystemName: "seal.fill"
    )

    static let michtersToast = Bottle(
        name: "Michter's Toasted Barrel",
        distillery: "Michter's",
        proof: 91.4,
        msrp: 60.00,
        category: .bourbon,
        imageSystemName: "leaf.fill"
    )

    static let highWestRye = Bottle(
        name: "High West Rendezvous Rye",
        distillery: "High West",
        proof: 92,
        msrp: 64.99,
        category: .rye,
        imageSystemName: "wind"
    )

    static let bottles: [Bottle] = [
        staggJr, blantons, eagleRare, weller12, eh10, michtersToast, highWestRye
    ]

    // MARK: Stores

    static let stores: [Store] = [
        Store(
            name: "Laurel Wine & Spirits",
            address: "312 Main St",
            city: "Laurel, MD",
            latitude: 39.0993,
            longitude: -76.8483,
            phone: "+13015550142"
        ),
        Store(
            name: "Calvert Discount Liquors",
            address: "9890 Washington Blvd",
            city: "Laurel, MD",
            latitude: 39.1015,
            longitude: -76.8662,
            phone: "+13015550178"
        ),
        Store(
            name: "Columbia Fine Wines",
            address: "6476 Dobbin Rd",
            city: "Columbia, MD",
            latitude: 39.2156,
            longitude: -76.8312,
            phone: "+14105550110"
        ),
        Store(
            name: "Capital Spirits",
            address: "1201 K St NW",
            city: "Washington, DC",
            latitude: 38.9026,
            longitude: -77.0281,
            phone: "+12025550199"
        ),
        Store(
            name: "Bel Air Bottle Shop",
            address: "5 N Main St",
            city: "Bel Air, MD",
            latitude: 39.5359,
            longitude: -76.3483,
            phone: "+14105550133"
        )
    ]

    // MARK: Sightings

    static let sightings: [Sighting] = {
        let now = Date()
        func ago(_ days: Double) -> Date { now.addingTimeInterval(-days * 86_400) }

        return [
            Sighting(
                bottle: staggJr,
                store: stores[0],
                price: 89.99,
                spottedAt: ago(1),
                source: .googleReview,
                excerpt: "Grabbed a Stagg Jr here yesterday for $90, they had three on the shelf.",
                confidence: .high
            ),
            Sighting(
                bottle: staggJr,
                store: stores[2],
                price: 129.99,
                spottedAt: ago(4),
                source: .yelp,
                excerpt: "Stagg Jr in stock but they're really proud of it, $130.",
                confidence: .medium
            ),
            Sighting(
                bottle: blantons,
                store: stores[1],
                price: 79.99,
                spottedAt: ago(2),
                source: .communityTip,
                excerpt: "Blanton's just dropped at Calvert, limit one per person.",
                confidence: .high
            ),
            Sighting(
                bottle: blantons,
                store: stores[3],
                price: 149.99,
                spottedAt: ago(6),
                source: .yelp,
                excerpt: "They always have Blanton's but it's marked way up.",
                confidence: .low
            ),
            Sighting(
                bottle: eagleRare,
                store: stores[0],
                price: 44.99,
                spottedAt: ago(3),
                source: .storePost,
                excerpt: "Fresh shipment of Eagle Rare 10 in today!",
                confidence: .high
            ),
            Sighting(
                bottle: weller12,
                store: stores[4],
                price: 99.99,
                spottedAt: ago(5),
                source: .googleReview,
                excerpt: "Found Weller 12 on the shelf, a bit over retail but available.",
                confidence: .medium
            ),
            Sighting(
                bottle: eh10,
                store: stores[2],
                price: 59.99,
                spottedAt: ago(7),
                source: .communityTip,
                excerpt: "EH Taylor SiB at Columbia Fine Wines, fair price.",
                confidence: .medium
            ),
            Sighting(
                bottle: michtersToast,
                store: stores[3],
                price: 119.99,
                spottedAt: ago(8),
                source: .yelp,
                confidence: .low
            ),
            Sighting(
                bottle: highWestRye,
                store: stores[4],
                price: 69.99,
                spottedAt: ago(2),
                source: .googleReview,
                excerpt: "Rendezvous Rye back in stock, grabbed two.",
                confidence: .high
            ),
            Sighting(
                bottle: eagleRare,
                store: stores[1],
                price: 49.99,
                spottedAt: ago(1),
                source: .storePost,
                confidence: .high
            )
        ]
    }()
}
