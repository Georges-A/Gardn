import SwiftUI

struct MarketView: View {
    @StateObject private var viewModel = MarketViewModel()

    private let screenBackground = Color(red: 0.97, green: 0.98, blue: 0.95)
    private let accentGreen = Color(red: 0.20, green: 0.45, blue: 0.29)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    SearchBarView(
                        text: $viewModel.searchText,
                        placeholder: "Search marketplace..."
                    )

                    HStack(spacing: 10) {
                        filterButton(
                            title: viewModel.selectedLocationFilter,
                            options: ["Exact Location", "Nearby", "Any Distance"],
                            selectionType: .location
                        )

                        filterButton(
                            title: viewModel.selectedPlantFilter,
                            options: ["Plant Type", "Seeds", "Cuttings"],
                            selectionType: .plant
                        )
                    }

                    if viewModel.filteredListings.isEmpty {
                        CardContainerView {
                            Text("No listings found.")
                                .foregroundColor(.secondary)
                                .font(.subheadline)
                        }
                    } else {
                        ForEach(viewModel.filteredListings) { listing in
                            CardContainerView {
                                VStack(alignment: .leading, spacing: 16) {
                                    HStack(alignment: .top, spacing: 14) {
                                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                                            .fill(accentGreen.opacity(0.10))
                                            .frame(width: 72, height: 72)
                                            .overlay(
                                                Image(systemName: listing.systemImage)
                                                    .font(.system(size: 24))
                                                    .foregroundColor(accentGreen)
                                            )

                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(listing.title)
                                                .font(.headline)
                                                .foregroundColor(.primary)

                                            Text("by \(listing.vendor)")
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)

                                            HStack(spacing: 8) {
                                                statusPill(text: listing.isVerified ? "Verified" : "Unverified")
                                                Text(listing.distance)
                                                    .font(.caption)
                                                    .foregroundColor(.secondary)
                                            }
                                        }

                                        Spacer()
                                    }

                                    HStack(spacing: 10) {
                                        actionButton(title: "Ask Question") {
                                            viewModel.askQuestion(for: listing)
                                        }

                                        actionButton(title: "Propose Swap", filled: true) {
                                            viewModel.proposeSwap(for: listing)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 8)
            }
            .background(screenBackground.ignoresSafeArea())
            .navigationTitle("Market")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private enum FilterSelectionType {
        case location
        case plant
    }

    private func filterButton(title: String, options: [String], selectionType: FilterSelectionType) -> some View {
        Menu {
            ForEach(options, id: \.self) { option in
                Button(option) {
                    switch selectionType {
                    case .location:
                        viewModel.selectedLocationFilter = option
                    case .plant:
                        viewModel.selectedPlantFilter = option
                    }
                }
            }
        } label: {
            HStack(spacing: 6) {
                Text(title)
                    .lineLimit(1)

                Image(systemName: "chevron.down")
                    .font(.caption2)
            }
            .font(.subheadline)
            .foregroundColor(.primary)
            .padding(.horizontal, 14)
            .padding(.vertical, 11)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(Color.black.opacity(0.06), lineWidth: 1)
            )
        }
    }

    private func statusPill(text: String) -> some View {
        Text(text)
            .font(.caption)
            .fontWeight(.medium)
            .foregroundColor(accentGreen)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(
                Capsule()
                    .fill(accentGreen.opacity(0.10))
            )
    }

    private func actionButton(title: String, filled: Bool = false, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(filled ? .white : accentGreen)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(filled ? accentGreen : Color.white)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(filled ? Color.clear : Color.black.opacity(0.06), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    MarketView()
}
