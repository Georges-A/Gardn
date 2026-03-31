import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()

    private let screenBackground = Color(red: 0.97, green: 0.98, blue: 0.95)
    private let accentGreen = Color(red: 0.20, green: 0.45, blue: 0.29)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Delft, NL")
                            .font(.headline)
                            .foregroundColor(.primary)

                        Text(viewModel.locationText)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    SearchBarView(
                        text: $viewModel.searchText,
                        placeholder: "Search plants, seeds, tips..."
                    )

                    CardContainerView {
                        VStack(alignment: .leading, spacing: 16) {
                            SectionHeaderView(title: "Starter kits")

                            HStack(spacing: 12) {
                                ForEach(viewModel.starterKits) { kit in
                                    starterItem(title: kit.name, icon: kit.systemImage)
                                }
                            }
                        }
                    }

                    CardContainerView {
                        VStack(alignment: .leading, spacing: 14) {
                            SectionHeaderView(title: "Trending near you")

                            if viewModel.filteredTrendingTopics.isEmpty {
                                Text("No matching topics found.")
                                    .foregroundColor(.secondary)
                                    .font(.subheadline)
                            } else {
                                ForEach(viewModel.filteredTrendingTopics, id: \.self) { topic in
                                    HStack(alignment: .top, spacing: 10) {
                                        Circle()
                                            .fill(accentGreen.opacity(0.18))
                                            .frame(width: 6, height: 6)
                                            .padding(.top, 7)

                                        Text(topic)
                                            .font(.subheadline)
                                            .foregroundColor(.primary)
                                    }
                                }
                            }
                        }
                    }

                    CardContainerView {
                        VStack(alignment: .leading, spacing: 14) {
                            SectionHeaderView(title: "Recent discussions")

                            if viewModel.filteredDiscussions.isEmpty {
                                Text("No matching discussions found.")
                                    .foregroundColor(.secondary)
                                    .font(.subheadline)
                            } else {
                                ForEach(viewModel.filteredDiscussions) { discussion in
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(discussion.title)
                                            .font(.headline)
                                            .foregroundColor(.primary)

                                        Text("\(discussion.replies) replies • \(discussion.timeAgo)")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                    .padding(.vertical, 2)

                                    if discussion.id != viewModel.filteredDiscussions.last?.id {
                                        Divider()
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
            .navigationTitle("Feed")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func starterItem(title: String, icon: String) -> some View {
        VStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(accentGreen.opacity(0.10))
                .frame(height: 74)
                .overlay(
                    Image(systemName: icon)
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(accentGreen)
                )

            Text(title)
                .font(.subheadline)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    FeedView()
}
