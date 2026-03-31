import Foundation
import Combine

final class MarketViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var selectedLocationFilter = "Exact Location"
    @Published var selectedPlantFilter = "Plant Type"

    @Published var listings: [SeedListing] = [
        SeedListing(
            title: "Heirloom Tomato Seeds",
            vendor: "Omar (Local)",
            isVerified: true,
            distance: "2km away",
            systemImage: "leaf.fill"
        ),
        SeedListing(
            title: "Basil Starter Pack",
            vendor: "Nina",
            isVerified: false,
            distance: "1.2km away",
            systemImage: "leaf"
        ),
        SeedListing(
            title: "Mint Cuttings",
            vendor: "Elias",
            isVerified: true,
            distance: "3km away",
            systemImage: "sprout"
        )
    ]

    var filteredListings: [SeedListing] {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return listings
        }

        return listings.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.vendor.localizedCaseInsensitiveContains(searchText)
        }
    }

    func askQuestion(for listing: SeedListing) {
        print("Ask question tapped for \(listing.title)")
    }

    func proposeSwap(for listing: SeedListing) {
        print("Propose swap tapped for \(listing.title)")
    }
}
