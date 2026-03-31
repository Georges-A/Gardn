import Foundation

struct SeedListing: Identifiable {
    let id = UUID()
    let title: String
    let vendor: String
    let isVerified: Bool
    let distance: String
    let systemImage: String
}
