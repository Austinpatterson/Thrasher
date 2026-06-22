import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            DiscoverView()
                .tabItem {
                    Label("Hunt", systemImage: "magnifyingglass")
                }

            MapView()
                .tabItem {
                    Label("Map", systemImage: "map")
                }

            WatchlistView()
                .tabItem {
                    Label("Watchlist", systemImage: "bell")
                }

            AccountView()
                .tabItem {
                    Label("Account", systemImage: "person.crop.circle")
                }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(HuntStore())
        .tint(.brandAmber)
}
