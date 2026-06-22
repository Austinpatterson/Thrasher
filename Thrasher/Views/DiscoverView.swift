import SwiftUI

/// The main "hunt" screen: search for a bottle and browse what the scanner has
/// surfaced, sorted so the best-value finds bubble up.
struct DiscoverView: View {
    @EnvironmentObject private var store: HuntStore

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16, pinnedViews: [.sectionHeaders]) {
                    categoryFilter

                    if store.filteredBottles.isEmpty {
                        emptyState
                    } else {
                        ForEach(store.filteredBottles) { bottle in
                            NavigationLink(value: bottle) {
                                BottleCard(bottle: bottle)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Thrasher")
            .navigationDestination(for: Bottle.self) { bottle in
                BottleDetailView(bottle: bottle)
            }
            .searchable(
                text: $store.searchText,
                prompt: "Try \"Stagg Jr\" or \"Blanton's\""
            )
        }
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(
                    title: "All",
                    isSelected: store.selectedCategory == nil
                ) {
                    store.selectedCategory = nil
                }
                ForEach(Bottle.Category.allCases) { category in
                    FilterChip(
                        title: category.rawValue,
                        isSelected: store.selectedCategory == category
                    ) {
                        store.selectedCategory =
                            store.selectedCategory == category ? nil : category
                    }
                }
            }
            .padding(.vertical, 4)
        }
    }

    private var emptyState: some View {
        ContentUnavailableView(
            "No bottles found",
            systemImage: "binoculars",
            description: Text("The scanner hasn't surfaced anything matching that. Try a different name or add it to your watchlist.")
        )
        .padding(.top, 60)
    }
}

private struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    Capsule().fill(isSelected ? Color.brandAmber : Color(.secondarySystemBackground))
                )
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}

/// A summary card for a bottle, showing the best price found and how many spots.
struct BottleCard: View {
    @EnvironmentObject private var store: HuntStore
    let bottle: Bottle

    private var bestPrice: Double? { store.bestPrice(for: bottle) }
    private var count: Int { store.sightingCount(for: bottle) }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: bottle.imageSystemName)
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 52, height: 52)
                .background(
                    LinearGradient(
                        colors: [.brandAmber, .brandDeep],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(bottle.name)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(bottle.distillery)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                HStack(spacing: 6) {
                    Label("\(count) spotted", systemImage: "mappin.and.ellipse")
                    if let msrp = bottle.msrp {
                        Text("· MSRP \(Format.price(msrp))")
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                if let bestPrice {
                    Text(Format.price(bestPrice))
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text("from")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                if store.isWatching(bottle) {
                    Image(systemName: "bell.fill")
                        .font(.caption)
                        .foregroundStyle(.brandAmber)
                }
            }
        }
        .padding(14)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    DiscoverView()
        .environmentObject(HuntStore())
        .tint(.brandAmber)
}
