import Foundation
import MapKit
import Combine

final class SocialViewModel: ObservableObject {
    @Published var selectedTab = 1

    @Published var discussions: [Discussion] = [
        Discussion(title: "Anyone trading herb planters?", replies: 3, timeAgo: "12 mins ago"),
        Discussion(title: "Tips for balcony tomatoes?", replies: 8, timeAgo: "1 hour ago")
    ]

    @Published var events: [Event] = [
        Event(
            title: "Weekend Seed Swap in Wilhelminapark",
            host: "Omar",
            skillLevel: "Beginner Friendly",
            rules: "Public venue, no sales",
            latitude: 52.0118,
            longitude: 4.3578
        ),
        Event(
            title: "Balcony Herb Meetup",
            host: "Lina",
            skillLevel: "All Levels",
            rules: "Bring one plant or seed packet",
            latitude: 52.0129,
            longitude: 4.3604
        )
    ]

    var defaultRegion: MKCoordinateRegion {
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 52.0118, longitude: 4.3578),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )
    }

    func rsvp(to event: Event) {
        print("RSVP tapped for \(event.title)")
    }

    func viewDetails(for event: Event) {
        print("View details tapped for \(event.title)")
    }
}
