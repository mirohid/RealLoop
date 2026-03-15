import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Active Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Image(systemName: "bolt.fill")
                                .foregroundColor(.rlPrimary)
                            Text("Active Challenges")
                                .font(Typography.title2)
                        }
                        .padding(.horizontal)
                        
                        ForEach(viewModel.activeChallenges) { challenge in
                            ChallengeCardView(challenge: challenge)
                                .padding(.horizontal)
                        }
                    }
                    
                    // Upcoming Section (List style)
                    if !viewModel.upcomingChallenges.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Image(systemName: "clock.fill")
                                    .foregroundColor(.orange)
                                Text("Upcoming")
                                    .font(Typography.title2)
                            }
                            .padding(.horizontal)
                            
                            ForEach(viewModel.upcomingChallenges) { challenge in
                                HStack {
                                    VStack {
                                        Text("OCT")
                                            .font(Typography.caption2.bold())
                                            .foregroundColor(.rlPrimary)
                                        Text("24")
                                            .font(Typography.title3)
                                            .foregroundColor(.rlPrimary)
                                    }
                                    .frame(width: 60, height: 60)
                                    .background(Color.rlPrimary.opacity(0.1))
                                    .cornerRadius(12)
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("STARTS IN 3 DAYS")
                                            .font(Typography.caption1.bold())
                                            .foregroundColor(.rlPrimary)
                                        Text(challenge.title)
                                            .font(Typography.headline)
                                        Text(challenge.desc)
                                            .font(Typography.caption1)
                                            .foregroundColor(.rlTextSecondary)
                                    }
                                    
                                    Spacer()
                                    
                                    Image(systemName: "bell.badge.fill")
                                        .foregroundColor(.rlPrimary)
                                        .padding()
                                        .background(Color.rlPrimary.opacity(0.1))
                                        .clipShape(Circle())
                                }
                                .padding()
                                .background(Color.rlCardBackground)
                                .cornerRadius(16)
                                .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.vertical)
            }
            .background(Color.rlBackground.edgesIgnoringSafeArea(.all))
            .navigationTitle("Challenge Showcase")
            .navigationBarItems(
                leading: Button(action: {}) { Image(systemName: "arrow.left") },
                trailing: Button(action: {}) { Image(systemName: "ellipsis") }
            )
        }
    }
}

#Preview {
    FeedView()
}
