import Foundation
import Combine

final class ProfileViewModel: ObservableObject {
    @Published var user = User(
        name: "LINA",
        role: "Beginner Gardener",
        inventorySummary: "2 Plants, 1 Seed Packet"
    )

    @Published var settingsOptions: [String] = [
        "Privacy & Visibility",
        "Language Preferences",
        "Community & Safety"
    ]
}
