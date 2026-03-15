import SwiftUI
import Combine
struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 16) {
                        ZStack(alignment: .bottomTrailing) {
                            Circle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 120, height: 120)
                                .overlay(Image(systemName: "person.fill").resizable().padding(30).foregroundColor(.white))
                            
                            // Edit Badge
                            Circle()
                                .fill(Color.rlPrimary)
                                .frame(width: 36, height: 36)
                                .overlay(Image(systemName: "pencil").foregroundColor(.white))
                                .offset(x: -4, y: -4)
                        }
                        
                        VStack(spacing: 4) {
                            Text(viewModel.user.name)
                                .font(Typography.title1)
                            Text(viewModel.user.bio ?? "Challenge Enthusiast")
                                .font(Typography.subheadline)
                                .foregroundColor(.rlTextSecondary)
                        }
                    }
                    .padding(.top)
                    
                    // Gamification Stats
                    HStack(spacing: 16) {
                        ProfileStatBox(title: "Impact Score", value: "\(viewModel.user.impactScore)", icon: "star.circle.fill", color: .yellow)
                        ProfileStatBox(title: "Current Streak", value: "\(viewModel.user.streak) Days", icon: "flame.fill", color: .orange)
                    }
                    .padding(.horizontal)
                    
                    // Sections
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Completed Challenges")
                            .font(Typography.title3)
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(viewModel.completedChallenges) { challenge in
                                    CompletedChallengeBadge(challenge: challenge)
                                }
                                
                                if viewModel.completedChallenges.isEmpty {
                                    Text("No completed challenges yet.")
                                        .foregroundColor(.gray)
                                        .font(Typography.subheadline)
                                        .padding()
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Created Challenges")
                            .font(Typography.title3)
                            .padding(.horizontal)
                        
                        ForEach(viewModel.createdChallenges) { challenge in
                            ChallengeCardView(challenge: challenge)
                                .padding(.horizontal)
                        }
                    }
                }
                .padding(.bottom, 32)
            }
            .background(Color.rlBackground.edgesIgnoringSafeArea(.bottom))
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing: Button(action: {}) { Image(systemName: "gearshape.fill").foregroundColor(.rlTextPrimary) })
        }
    }
}

struct ProfileStatBox: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(color)
            
            Text(value)
                .font(Typography.title3.bold())
            
            Text(title)
                .font(Typography.caption1)
                .foregroundColor(.rlTextSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.rlCardBackground)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct CompletedChallengeBadge: View {
    let challenge: Challenge
    
    var body: some View {
        VStack {
            Circle()
                .fill(Color.green.opacity(0.2))
                .frame(width: 80, height: 80)
                .overlay(Image(systemName: "checkmark.seal.fill").foregroundColor(.green).font(.largeTitle))
            
            Text(challenge.title)
                .font(Typography.caption1.bold())
                .frame(width: 100)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
    }
}

#Preview {
    ProfileView()
}
