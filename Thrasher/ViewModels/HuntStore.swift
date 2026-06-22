import Foundation
import Combine

/// Central observable store for the app. Holds the catalog of sightings, the
/// user's watchlist, search state, and subscription status. In a production
/// build the sightings would come from a backend fed by the AI scanner; here
/// they are seeded from `SampleData`.
@MainActor
final class HuntStore: ObservableObject {

    @Published var sightings: [Sighting]
    @Published var searchText: String = ""
    @Published var selectedCategory: Bottle.Category?
    @Published var watchlistBottleIDs: Set<UUID> = []
    @Published var isSubscribed: Bool = false

    init(sightings: [Sighting] = SampleData.sightings) {
        self.sightings = sightings
    }

    // MARK: - Derived data

    /// Unique bottles that currently have at least one sighting.
    var trackedBottles: [Bottle] {
        var seen: Set<UUID> = []
        var result: [Bottle] = []
        for sighting in sightings where !seen.contains(sighting.bottle.id) {
            seen.insert(sighting.bottle.id)
            result.append(sighting.bottle)
        }
        return result.sorted { $0.name < $1.name }
    }

    /// Bottles filtered by the current search text and category selection.
    var filteredBottles: [Bottle] {
        trackedBottles.filter { bottle in
            let matchesCategory = selectedCategory == nil || bottle.category == selectedCategory
            let matchesSearch = searchText.isEmpty
                || bottle.name.localizedCaseInsensitiveContains(searchText)
                || bottle.distillery.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }

    /// All sightings sorted newest-first.
    var recentSightings: [Sighting] {
        sightings.sorted { $0.spottedAt > $1.spottedAt }
    }

    func sightings(for bottle: Bottle) -> [Sighting] {
        sightings
            .filter { $0.bottle.id == bottle.id }
            .sorted { $0.price < $1.price }
    }

    /// Lowest current price seen for a bottle, if any.
    func bestPrice(for bottle: Bottle) -> Double? {
        sightings(for: bottle).map(\.price).min()
    }

    func sightingCount(for bottle: Bottle) -> Int {
        sightings(for: bottle).count
    }

    // MARK: - Watchlist

    func isWatching(_ bottle: Bottle) -> Bool {
        watchlistBottleIDs.contains(bottle.id)
    }

    func toggleWatch(_ bottle: Bottle) {
        if watchlistBottleIDs.contains(bottle.id) {
            watchlistBottleIDs.remove(bottle.id)
        } else {
            watchlistBottleIDs.insert(bottle.id)
        }
    }

    var watchedBottles: [Bottle] {
        trackedBottles.filter { watchlistBottleIDs.contains($0.id) }
    }

    /// Recent sightings that match bottles on the user's watchlist.
    var watchlistAlerts: [Sighting] {
        recentSightings.filter { watchlistBottleIDs.contains($0.bottle.id) }
    }

    // MARK: - Subscription

    func subscribe() {
        isSubscribed = true
    }
}
