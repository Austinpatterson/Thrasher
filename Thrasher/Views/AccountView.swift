import SwiftUI

struct AccountView: View {
    @EnvironmentObject private var store: HuntStore
    @State private var showPaywall = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    if store.isSubscribed {
                        Label {
                            VStack(alignment: .leading) {
                                Text("Thrasher Pro").font(.headline)
                                Text("Active · unlimited hunts & alerts")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundStyle(.green)
                        }
                    } else {
                        Button {
                            showPaywall = true
                        } label: {
                            HStack {
                                Image(systemName: "bolt.fill")
                                    .foregroundStyle(.brandAmber)
                                VStack(alignment: .leading) {
                                    Text("Upgrade to Pro").font(.headline)
                                    Text("Unlimited alerts for the bottles you hunt")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.tertiary)
                            }
                        }
                    }
                }

                Section("Hunting range") {
                    LabeledContent("Region", value: "Baltimore–Washington")
                    LabeledContent("Stores tracked", value: "\(SampleData.stores.count)")
                    LabeledContent("Bottles tracked", value: "\(store.trackedBottles.count)")
                }

                Section("Notifications") {
                    Toggle("Push alerts", isOn: .constant(true))
                    Toggle("Only high-confidence sightings", isOn: .constant(false))
                }

                Section {
                    LabeledContent("Signed in as", value: "you@example.com")
                } footer: {
                    Text("Thrasher surfaces community and public-review intel on allocated bottles. Prices and availability change fast — always call ahead.")
                }
            }
            .navigationTitle("Account")
            .sheet(isPresented: $showPaywall) {
                PaywallView()
            }
        }
    }
}

#Preview {
    AccountView()
        .environmentObject(HuntStore())
        .tint(.brandAmber)
}
