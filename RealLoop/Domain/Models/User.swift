import Foundation

struct User: Identifiable, Codable {
    let id: String
    var name: String
    var email: String
    var profileImageUrl: String?
    var bio: String?
    var impactScore: Int
    var streak: Int
    var createdAt: Date
    
    // Sample Data
    static let currentUser = User(
        id: "usr_123",
        name: "Alex Rivera",
        email: "alex@example.com",
        profileImageUrl: nil,
        bio: "Challenge Creator • 12 days left",
        impactScore: 2840,
        streak: 12,
        createdAt: Date()
    )
}
