import SwiftUI

/// Subscription paywall. The idea from the brief is a cheap monthly rate that
/// unlocks unlimited hunting and real-time alerts.
struct PaywallView: View {
    @EnvironmentObject private var store: HuntStore
    @Environment(\.dismiss) private var dismiss
    @State private var selectedPlan: Plan = .monthly

    enum Plan: String, CaseIterable, Identifiable {
        case monthly = "Monthly"
        case annual = "Annual"

        var id: String { rawValue }
        var price: String { self == .monthly ? "$4.99/mo" : "$39.99/yr" }
        var subtitle: String { self == .monthly ? "Billed monthly" : "Save 33% · billed yearly" }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(.brandAmber)
                        Text("Thrasher Pro")
                            .font(.largeTitle.bold())
                        Text("Stop overpaying habibi down the street.")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top)

                    VStack(alignment: .leading, spacing: 14) {
                        FeatureRow(icon: "infinity", title: "Unlimited bottle watches")
                        FeatureRow(icon: "bell.badge.fill", title: "Real-time alerts when your bottle drops")
                        FeatureRow(icon: "magnifyingglass", title: "AI scanning of reviews & community tips")
                        FeatureRow(icon: "tag.fill", title: "Markup warnings so you skip the gougers")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                    VStack(spacing: 12) {
                        ForEach(Plan.allCases) { plan in
                            PlanOption(
                                plan: plan,
                                isSelected: selectedPlan == plan
                            ) {
                                selectedPlan = plan
                            }
                        }
                    }

                    Button {
                        store.subscribe()
                        dismiss()
                    } label: {
                        Text("Start hunting")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.brandAmber)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }

                    Text("Cancel anytime. Auto-renews until cancelled.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationTitle("Go Pro")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }
}

private struct FeatureRow: View {
    let icon: String
    let title: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.brandAmber)
                .frame(width: 28)
            Text(title)
            Spacer()
        }
    }
}

private struct PlanOption: View {
    let plan: PaywallView.Plan
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(plan.rawValue).font(.headline)
                    Text(plan.subtitle).font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                Text(plan.price).font(.headline)
                Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                    .foregroundStyle(isSelected ? Color.brandAmber : Color.secondary)
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(isSelected ? Color.brandAmber : Color.clear, lineWidth: 2)
            )
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PaywallView()
        .environmentObject(HuntStore())
        .tint(.brandAmber)
}
