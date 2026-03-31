import Foundation
import CoreLocation

struct Event: Identifiable {
    let id = UUID()
    let title: String
    let host: String
    let skillLevel: String
    let rules: String
    let latitude: Double
    let longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
