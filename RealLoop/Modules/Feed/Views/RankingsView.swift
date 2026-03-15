import SwiftUI

struct RankingsView: View {
    @State private var selectedTab = 0 // 0 for Friends, 1 for Global
    
    var body: some View {
        NavigationView {
            VStack {
                // Custom Tab Selector
                HStack {
                    TabButton(title: "Friends", isSelected: selectedTab == 0) {
                        selectedTab = 0
                    }
                    TabButton(title: "Global", isSelected: selectedTab == 1) {
                        selectedTab = 1
                    }
                }
                .padding(.horizontal)
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Top 3 Podium
                        PodiumView()
                            .padding(.top, 24)
                        
                        // List
                        VStack(spacing: 12) {
                            RankRow(rank: 4, name: "Jane Cooper", score: 945, detail: "TOP 5%", trend: .up(2))
                            
                            RankRow(rank: 5, name: "You", score: 890, detail: "YOUR RANKING", trend: .same, isHighlighted: true)
                            
                            RankRow(rank: 6, name: "Lily Thompson", score: 720, detail: "TOP 10%", trend: .down(1))
                            
                            RankRow(rank: 7, name: "David Miller", score: 685, detail: "TOP 12%", trend: .up(4))
                            
                            RankRow(rank: 8, name: "Sophia Grace", score: 610, detail: "TOP 15%", trend: .same)
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .background(Color.rlBackground.edgesIgnoringSafeArea(.bottom))
            .navigationTitle("Leaderboard")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button(action:{}) { Image(systemName: "chevron.left").foregroundColor(.rlPrimary) },
                trailing: Button(action:{}) { Image(systemName: "magnifyingglass").foregroundColor(.rlPrimary) }
            )
        }
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack {
                Text(title)
                    .font(Typography.headline)
                    .foregroundColor(isSelected ? .rlPrimary : .gray)
                
                Rectangle()
                    .fill(isSelected ? Color.rlPrimary : Color.clear)
                    .frame(height: 2)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct PodiumView: View {
    var body: some View {
        HStack(alignment: .bottom, spacing: 16) {
            // Rank 2
            PodiumItem(rank: 2, name: "Sarah K.", score: 1250, size: 80, badgeColor: .gray)
            
            // Rank 1
            PodiumItem(rank: 1, name: "Alex Chen", score: 2840, size: 100, badgeColor: .rlPrimary, isWinner: true)
                .offset(y: -20)
            
            // Rank 3
            PodiumItem(rank: 3, name: "Marcus V.", score: 1100, size: 80, badgeColor: .orange)
        }
    }
}

struct PodiumItem: View {
    let rank: Int
    let name: String
    let score: Int
    let size: CGFloat
    let badgeColor: Color
    var isWinner: Bool = false
    
    var body: some View {
        VStack(spacing: 8) {
            if isWinner {
                Image(systemName: "star.circle.fill")
                    .foregroundColor(.rlPrimary)
                    .font(.title)
            }
            
            ZStack(alignment: .bottom) {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: size, height: size)
                    .overlay(Image(systemName: "person.fill").resizable().scaledToFit().padding().foregroundColor(.white))
                    .overlay(Circle().stroke(badgeColor, lineWidth: 3))
                
                Text("\(rank)")
                    .font(Typography.caption1.bold())
                    .foregroundColor(.white)
                    .frame(width: 24, height: 24)
                    .background(badgeColor)
                    .clipShape(Circle())
                    .offset(y: 12)
            }
            
            Text(name)
                .font(Typography.subheadline.bold())
                .padding(.top, 8)
            
            Text("\(score)")
                .font(Typography.headline)
                .foregroundColor(.rlPrimary)
        }
    }
}

enum Trend {
    case up(Int)
    case down(Int)
    case same
}

struct RankRow: View {
    let rank: Int
    let name: String
    let score: Int
    let detail: String
    let trend: Trend
    var isHighlighted: Bool = false
    
    var body: some View {
        HStack(spacing: 16) {
            Text("\(rank)")
                .font(Typography.title3.bold())
                .foregroundColor(.gray)
                .frame(width: 30)
            
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
                .overlay(Image(systemName: "person.fill").foregroundColor(.white))
            
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(Typography.headline)
                Text(detail)
                    .font(Typography.caption2)
                    .foregroundColor(isHighlighted ? .rlPrimary : .gray)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(score)")
                    .font(Typography.headline.bold())
                
                switch trend {
                case .up(let val):
                    HStack(spacing: 2) {
                        Image(systemName: "arrow.up")
                        Text("\(val)")
                    }
                    .font(Typography.caption2)
                    .foregroundColor(.green)
                case .down(let val):
                    HStack(spacing: 2) {
                        Image(systemName: "arrow.down")
                        Text("\(val)")
                    }
                    .font(Typography.caption2)
                    .foregroundColor(.red)
                case .same:
                    Text("-")
                        .font(Typography.caption2)
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(isHighlighted ? Color.rlPrimary.opacity(0.1) : Color.clear)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isHighlighted ? Color.rlPrimary : Color.clear, lineWidth: 1)
        )
        .cornerRadius(12)
    }
}

#Preview {
    RankingsView()
}
