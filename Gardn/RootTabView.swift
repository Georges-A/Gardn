import SwiftUI

struct RootTabView: View {
    private let darkGreen = Color(red: 0.19, green: 0.40, blue: 0.24)

    init() {
        UITabBar.appearance().backgroundColor = UIColor.white
    }

    var body: some View {
        TabView {
            FeedView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Feed")
                }

            MarketView()
                .tabItem {
                    Image(systemName: "cart.fill")
                    Text("Market")
                }

            SocialView()
                .tabItem {
                    Image(systemName: "person.2.fill")
                    Text("Social")
                }

            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
        .tint(darkGreen)
    }
}

#Preview {
    RootTabView()
}
