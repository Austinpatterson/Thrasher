import SwiftUI

/// Detail for a single bottle: all sightings sorted by price, each showing the
/// store, location, source of the intel, markup, and freshness.
struct BottleDetailView: View {
    @EnvironmentObject private var store: HuntStore
    let bottle: Bottle

    private var sightings: [Sighting] { store.sightings(for: bottle) }

    var body: some View {
        List {
            Section {
                header
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }

            Section("Where it's been spotted") {
                ForEach(sightings) { sighting in
                    SightingRow(sighting: sighting)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(bottle.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    store.toggleWatch(bottle)
                } label: {
                    Image(systemName: store.isWatching(bottle) ? "bell.fill" : "bell")
                }
                .accessibilityLabel(store.isWatching(bottle) ? "Stop watching" : "Watch this bottle")
            }
        }
    }

    private var header: some View {
        VStack(spacing: 12) {
            Image(systemName: bottle.imageSystemName)
                .font(.system(size: 44))
                .foregroundStyle(.white)
                .frame(width: 92, height: 92)
                .background(
                    LinearGradient(
                        colors: [.brandAmber, .brandDeep],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

            Text(bottle.distillery)
                .font(.headline)
                .foregroundStyle(.secondary)

            HStack(spacing: 20) {
                if let proof = bottle.proof {
                    stat(value: String(format: "%.1f", proof), label: "Proof")
                }
                if let msrp = bottle.msrp {
                    stat(value: Format.price(msrp), label: "MSRP")
                }
                if let best = store.bestPrice(for: bottle) {
                    stat(value: Format.price(best), label: "Best found")
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
    }

    private func stat(value: String, label: String) -> some View {
        VStack(spacing: 2) {
            Text(value).font(.headline)
            Text(label).font(.caption).foregroundStyle(.secondary)
        }
    }
}

struct SightingRow: View {
    let sighting: Sighting

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(sighting.store.name)
                        .font(.headline)
                    Text("\(sighting.store.address) · \(sighting.store.city)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text(Format.price(sighting.price))
                        .font(.headline)
                    if let markup = sighting.markup {
                        Text(Format.markup(markup))
                            .font(.caption2)
                            .foregroundStyle(Color.markup(markup))
                    }
                }
            }

            if let excerpt = sighting.excerpt {
                Text("“\(excerpt)”")
                    .font(.callout)
                    .italic()
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 10) {
                Label(sighting.source.rawValue, systemImage: sighting.source.systemImage)
                Circle()
                    .fill(Color.confidence(sighting.confidence))
                    .frame(width: 8, height: 8)
                Text("\(sighting.confidence.rawValue) confidence")
                Spacer()
                Text(Format.relative(sighting.spottedAt))
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        BottleDetailView(bottle: SampleData.staggJr)
            .environmentObject(HuntStore())
    }
    .tint(.brandAmber)
}
