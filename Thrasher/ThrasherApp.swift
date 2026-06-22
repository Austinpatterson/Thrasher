import SwiftUI

@main
struct ThrasherApp: App {
    @StateObject private var store = HuntStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .tint(.brandAmber)
        }
    }
}
