import Foundation
import Combine

final class FeedViewModel: ObservableObject {
    @Published var locationText = "Wilhelminapark, Delft (NL)"
    @Published var searchText = ""

    @Published var starterKits: [PlantKit] = [
        PlantKit(name: "Mint", systemImage: "leaf.fill"),
        PlantKit(name: "Basil", systemImage: "leaf.circle.fill"),
        PlantKit(name: "Thyme", systemImage: "camera.macro")
    ]

    @Published var trendingTopics: [String] = [
        "Tomato Seeds (Available locally)",
        "How to grow cilantro indoors"
    ]

    @Published var recentDiscussions: [Discussion] = [
        Discussion(title: "Where to find perlite?", replies: 4, timeAgo: "10 mins ago"),
        Discussion(title: "Best balcony herbs for spring?", replies: 7, timeAgo: "25 mins ago")
    ]

    var filteredTrendingTopics: [String] {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return trendingTopics
        }

        return trendingTopics.filter {
            $0.localizedCaseInsensitiveContains(searchText)
        }
    }

    var filteredDiscussions: [Discussion] {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return recentDiscussions
        }

        return recentDiscussions.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
}
