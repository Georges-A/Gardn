import Foundation

struct Discussion: Identifiable {
    let id = UUID()
    let title: String
    let replies: Int
    let timeAgo: String
}
