import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()

    private let screenBackground = Color(red: 0.97, green: 0.98, blue: 0.95)
    private let accentGreen = Color(red: 0.20, green: 0.45, blue: 0.29)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(spacing: 14) {
                        Circle()
                            .fill(accentGreen.opacity(0.12))
                            .frame(width: 72, height: 72)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.system(size: 28))
                                    .foregroundColor(accentGreen)
                            )

                        VStack(alignment: .leading, spacing: 4) {
                            Text(viewModel.user.name)
                                .font(.title3)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)

                            Text(viewModel.user.role)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }

                        Spacer()
                    }

                    CardContainerView {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Garden Inventory")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)

                            Text(viewModel.user.inventorySummary)
                                .font(.headline)
                                .foregroundColor(.primary)
                        }
                    }

                    CardContainerView {
                        VStack(alignment: .leading, spacing: 0) {
                            Text("Settings")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                                .padding(.bottom, 10)

                            ForEach(Array(viewModel.settingsOptions.enumerated()), id: \.offset) { index, option in
                                settingsRow(title: option)

                                if index != viewModel.settingsOptions.count - 1 {
                                    Divider()
                                }
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 8)
            }
            .background(screenBackground.ignoresSafeArea())
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func settingsRow(title: String) -> some View {
        Button(action: {
            print("\(title) tapped")
        }) {
            HStack {
                Text(title)
                    .foregroundColor(.primary)
                    .font(.subheadline)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ProfileView()
}
