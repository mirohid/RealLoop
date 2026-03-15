import SwiftUI

struct ChallengeCardView: View {
    let challenge: Challenge
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Placeholder Image area
            ZStack(alignment: .topLeading) {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 180)
                    .overlay(
                        Image(systemName: "figure.run")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                    )
                
                if challenge.status == .active {
                    Text("ACTIVE")
                        .font(Typography.caption1)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.rlPrimary)
                        .foregroundColor(.white)
                        .cornerRadius(4)
                        .padding(12)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            VStack(alignment: .leading, spacing: 6) {
                Text(challenge.title)
                    .font(Typography.title3)
                    .foregroundColor(.rlTextPrimary)
                
                Text(challenge.desc)
                    .font(Typography.subheadline)
                    .foregroundColor(.rlTextSecondary)
                    .lineLimit(2)
            }
            .padding(.horizontal, 12)
            
            Divider()
                .padding(.horizontal, 12)
            
            HStack {
                HStack(spacing: 8) {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 32, height: 32)
                        .overlay(Image(systemName: "person.fill").foregroundColor(.white).font(.caption))
                    
                    VStack(alignment: .leading) {
                        Text("Creator Name") // To be mapped from user id
                            .font(Typography.footnote.bold())
                        Text("Challenge Creator")
                            .font(Typography.caption1)
                            .foregroundColor(.rlTextSecondary)
                    }
                }
                
                Spacer()
                
                Button(action: {}) {
                    Text("Join Now")
                        .font(Typography.subheadline.bold())
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.rlPrimary)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 16)
        }
        .background(Color.rlCardBackground)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ChallengeCardView(challenge: Challenge.samples[0])
        .padding()
}
