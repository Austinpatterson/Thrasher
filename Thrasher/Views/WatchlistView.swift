import SwiftUI

/// The user's tracked bottles plus a feed of fresh sightings matching them.
/// This is the feature that pages a hunter when "their" bottle shows up.
struct WatchlistView: View {
    @EnvironmentObject private var store: HuntStore

    var body: some View {
        NavigationStack {
            Group {
                if store.watchedBottles.isEmpty {
                    emptyState
                } else {
                    List {
                        Section("Recent alerts") {
                            if store.watchlistAlerts.isEmpty {
                                Text("No new sightings yet. We'll notify you when one of your bottles turns up.")
                                    .font(.callout)
                                    .foregroundStyle(.secondary)
                            } else {
                                ForEach(store.watchlistAlerts) { sighting in
                                    NavigationLink(value: sighting.bottle) {
                                        AlertRow(sighting: sighting)
                                    }
                                }
                            }
                        }

                        Section("Watching") {
                            ForEach(store.watchedBottles) { bottle in
                                NavigationLink(value: bottle) {
                                    BottleCard(bottle: bottle)
                                        .listRowInsets(EdgeInsets())
                                }
                                .listRowBackground(Color.clear)
                            }
                            .onDelete(perform: stopWatching)
                        }
                    }
                }
            }
            .navigationTitle("Watchlist")
            .navigationDestination(for: Bottle.self) { bottle in
                BottleDetailView(bottle: bottle)
            }
        }
    }

    private func stopWatching(at offsets: IndexSet) {
        for index in offsets {
            store.toggleWatch(store.watchedBottles[index])
        }
    }

    private var emptyState: some View {
        ContentUnavailableView {
            Label("No bottles watched", systemImage: "bell.slash")
        } description: {
            Text("Add bottles from the Hunt tab and get alerted the moment the scanner finds one near you.")
        }
    }
}

private struct AlertRow: View {
    let sighting: Sighting

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: sighting.source.systemImage)
                .foregroundStyle(.brandAmber)
            VStack(alignment: .leading, spacing: 2) {
                Text("\(sighting.bottle.name) at \(sighting.store.name)")
                    .font(.subheadline.weight(.semibold))
                Text("\(Format.price(sighting.price)) · \(sighting.store.city) · \(Format.relative(sighting.spottedAt))")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    let store = HuntStore()
    store.toggleWatch(SampleData.staggJr)
    store.toggleWatch(SampleData.blantons)
    return WatchlistView()
        .environmentObject(store)
        .tint(.brandAmber)
}
