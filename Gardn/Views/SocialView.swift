import SwiftUI
import MapKit

struct SocialView: View {
    @StateObject private var viewModel = SocialViewModel()
    @State private var position: MapCameraPosition

    private let screenBackground = Color(red: 0.97, green: 0.98, blue: 0.95)
    private let accentGreen = Color(red: 0.20, green: 0.45, blue: 0.29)

    init() {
        let initialRegion = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 52.0118, longitude: 4.3578),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )
        _position = State(initialValue: .region(initialRegion))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Picker("Social Section", selection: $viewModel.selectedTab) {
                        Text("Discussions").tag(0)
                        Text("Events").tag(1)
                    }
                    .pickerStyle(.segmented)

                    if viewModel.selectedTab == 1 {
                        Map(position: $position) {
                            ForEach(viewModel.events) { event in
                                Marker(event.title, coordinate: event.coordinate)
                                    .tint(.green)
                            }
                        }
                        .frame(height: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .stroke(Color.black.opacity(0.05), lineWidth: 1)
                        )
                    }

                    if viewModel.selectedTab == 1 {
                        ForEach(viewModel.events) { event in
                            CardContainerView {
                                VStack(alignment: .leading, spacing: 14) {
                                    Text(event.title)
                                        .font(.headline)
                                        .foregroundColor(.primary)

                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("Host: \(event.host)")
                                        Text("Skill level: \(event.skillLevel)")
                                        Text("Rules: \(event.rules)")
                                    }
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)

                                    HStack(spacing: 10) {
                                        button(title: "View Details") {
                                            centerMap(on: event)
                                            viewModel.viewDetails(for: event)
                                        }

                                        button(title: "RSVP", filled: true) {
                                            viewModel.rsvp(to: event)
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        ForEach(viewModel.discussions) { discussion in
                            CardContainerView {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(discussion.title)
                                        .font(.headline)
                                        .foregroundColor(.primary)

                                    Text("\(discussion.replies) replies • \(discussion.timeAgo)")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 8)
            }
            .background(screenBackground.ignoresSafeArea())
            .navigationTitle("Social")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func centerMap(on event: Event) {
        let region = MKCoordinateRegion(
            center: event.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008)
        )
        position = .region(region)
    }

    private func button(title: String, filled: Bool = false, action: @escaping () -> Void) -> some View {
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
    SocialView()
}
