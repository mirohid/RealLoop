import SwiftUI

struct ChallengeDetailView: View {
    let challenge: Challenge
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Header Image
                ZStack(alignment: .bottomLeading) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.8))
                        .frame(height: 300)
                        .overlay(
                            Image(systemName: "figure.walk")
                                .font(.system(size: 100))
                                .foregroundColor(.white.opacity(0.5))
                        )
                    
                    // Gradient Overlay
                    LinearGradient(gradient: Gradient(colors: [.clear, .black.opacity(0.8)]), startPoint: .top, endPoint: .bottom)
                        .frame(height: 150)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ACTIVE NOW")
                            .font(Typography.caption1.bold())
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.rlPrimary)
                            .foregroundColor(.white)
                            .cornerRadius(16)
                        
                        Text(challenge.title)
                            .font(Typography.title1)
                            .foregroundColor(.white)
                    }
                    .padding()
                }
                
                VStack(alignment: .leading, spacing: 24) {
                    // Chain Section
                    VStack(alignment: .leading) {
                        Text("THE CHAIN")
                            .font(Typography.caption1.bold())
                            .foregroundColor(.rlTextSecondary)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ChainUserNode(name: "Sarah", isYou: false)
                                Image(systemName: "arrow.right").foregroundColor(.gray)
                                ChainUserNode(name: "Mike", isYou: false)
                                Image(systemName: "arrow.right").foregroundColor(.gray)
                                ChainUserNode(name: "YOU", isYou: true)
                                Image(systemName: "arrow.right").foregroundColor(.gray)
                                
                                VStack {
                                    Circle()
                                        .stroke(style: StrokeStyle(lineWidth: 2, dash: [5]))
                                        .foregroundColor(.gray)
                                        .frame(width: 50, height: 50)
                                        .overlay(Image(systemName: "plus").foregroundColor(.gray))
                                    Text("Next?")
                                        .font(Typography.caption2)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                    
                    // Stats boxes
                    HStack(spacing: 16) {
                        StatBox(icon: "timer", title: "TIME LIMIT", value: "24 Hours")
                        StatBox(icon: "mappin.and.ellipse", title: "GOAL", value: "5.0 KM")
                    }
                    
                    // About
                    VStack(alignment: .leading, spacing: 12) {
                        Text("ABOUT CHALLENGE")
                            .font(Typography.caption1.bold())
                            .foregroundColor(.rlTextSecondary)
                        
                        Text(challenge.desc)
                            .font(Typography.body)
                            .foregroundColor(.rlTextPrimary)
                    }
                    
                    // Overall Stats
                    HStack {
                        Spacer()
                        VStack {
                            Text("128")
                                .font(Typography.title1)
                            Text("CHAIN LENGTH")
                                .font(Typography.caption2)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Divider().frame(height: 40)
                        Spacer()
                        VStack {
                            Text("1.2k")
                                .font(Typography.title1)
                            Text("TOTAL RUNNERS")
                                .font(Typography.caption2)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding()
                    .background(Color.rlCardBackground)
                    .cornerRadius(16)
                    
                }
                .padding()
                
                Spacer(minLength: 100)
            }
        }
        .edgesIgnoringSafeArea(.top)
        // Bottom sticky button
        .overlay(
            VStack {
                Spacer()
                Button(action: {}) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Complete & Pass On")
                    }
                }
                .primaryButtonStyle()
                .padding()
                .background(Color.rlBackground.opacity(0.95))
            }
        )
    }
}

struct ChainUserNode: View {
    let name: String
    let isYou: Bool
    
    var body: some View {
        VStack {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 50, height: 50)
                .overlay(Image(systemName: "person.fill").foregroundColor(.white))
                .overlay(
                    Circle().stroke(isYou ? Color.rlPrimary : Color.clear, lineWidth: 3)
                )
            
            Text(name)
                .font(Typography.caption2.bold())
                .foregroundColor(isYou ? .rlPrimary : .rlTextPrimary)
        }
    }
}

struct StatBox: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.rlPrimary)
                .font(.title2)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(Typography.caption2.bold())
                    .foregroundColor(.rlPrimary)
                Text(value)
                    .font(Typography.title3.bold())
                    .foregroundColor(.rlPrimary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.rlPrimary.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    ChallengeDetailView(challenge: Challenge.samples[0])
}
