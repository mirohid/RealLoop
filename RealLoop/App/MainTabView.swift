import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @State private var showCreateChallenge = false
    
    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            ExploreMapView()
                .tabItem {
                    Image(systemName: "safari.fill")
                    Text("Explore")
                }
                .tag(1)
            
            // Dummy view for the floating action button tab
            Color.clear
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                    Text("Add")
                }
                .tag(2)
            
            RankingsView()
                .tabItem {
                    Image(systemName: "trophy.fill")
                    Text("Rankings")
                }
                .tag(3)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(4)
        }
        .accentColor(Color.rlPrimary)
        // Intercepting tab selection for the Add button
        .onChange(of: selectedTab) { newValue in
            if newValue == 2 {
                showCreateChallenge = true
                selectedTab = 0 // Revert selection or previous selection
            }
        }
        .sheet(isPresented: $showCreateChallenge) {
            CreateChallengeView()
        }
    }
}

#Preview {
    MainTabView()
}
