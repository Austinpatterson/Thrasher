import SwiftUI
import MapKit

/// Map of every recent sighting, pinned to the store where it was found.
struct MapView: View {
    @EnvironmentObject private var store: HuntStore
    @State private var selectedSighting: Sighting?
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 39.10, longitude: -76.85),
            span: MKCoordinateSpan(latitudeDelta: 1.2, longitudeDelta: 1.2)
        )
    )

    var body: some View {
        NavigationStack {
            Map(position: $position, selection: $selectedSighting) {
                ForEach(store.recentSightings) { sighting in
                    Marker(
                        sighting.bottle.name,
                        systemImage: sighting.bottle.imageSystemName,
                        coordinate: sighting.store.coordinate
                    )
                    .tint(.markup(sighting.markup))
                    .tag(sighting)
                }
            }
            .mapStyle(.standard(pointsOfInterest: .excludingAll))
            .navigationTitle("Map")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selectedSighting) { sighting in
                SightingSheet(sighting: sighting)
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
            }
        }
    }
}

private struct SightingSheet: View {
    let sighting: Sighting

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: sighting.bottle.imageSystemName)
                    .font(.title)
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.brandAmber)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                VStack(alignment: .leading) {
                    Text(sighting.bottle.name).font(.title3.bold())
                    Text(sighting.bottle.distillery).foregroundStyle(.secondary)
                }
                Spacer()
            }

            Divider()

            SightingRow(sighting: sighting)

            if let phone = sighting.store.phone,
               let url = URL(string: "tel://\(phone)") {
                Link(destination: url) {
                    Label("Call the store", systemImage: "phone.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.brandAmber)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            }

            let coord = sighting.store.coordinate
            if let mapsURL = URL(string: "http://maps.apple.com/?daddr=\(coord.latitude),\(coord.longitude)") {
                Link(destination: mapsURL) {
                    Label("Directions", systemImage: "arrow.triangle.turn.up.right.diamond.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            }

            Spacer()
        }
        .padding()
    }
}

#Preview {
    MapView()
        .environmentObject(HuntStore())
        .tint(.brandAmber)
}
