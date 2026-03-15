import Foundation
import SwiftUI

enum ChallengeStatus: String, Codable {
    case active
    case upcoming
    case completed
}

enum ProofType: String, Codable, CaseIterable {
    case photo = "Photo"
    case video = "Video"
    case journal = "Journal"
    case location = "Location"
}

struct Challenge: Identifiable, Codable {
    let id: String
    var title: String
    var desc: String
    var creatorId: String // Links to User.id
    var durationDays: Int
    var proofTypes: [ProofType]
    var status: ChallengeStatus
    var participantsCount: Int
    var imageUrl: String?
    var createdAt: Date
    
    // Sample Data
    static let samples = [
        Challenge(id: "c_1", title: "30-Day Fitness Streak", desc: "Join 450+ participants in this high-intensity daily workout challenge.", creatorId: "usr_123", durationDays: 30, proofTypes: [.photo, .location], status: .active, participantsCount: 450, imageUrl: nil, createdAt: Date()),
        Challenge(id: "c_2", title: "Morning Yoga Flow", desc: "15 min daily mindfulness", creatorId: "usr_456", durationDays: 14, proofTypes: [.video], status: .upcoming, participantsCount: 120, imageUrl: nil, createdAt: Date().addingTimeInterval(86400 * 3)), // Starts in 3 days
        Challenge(id: "c_3", title: "Hydration Hero", desc: "Drink 2L water daily", creatorId: "usr_789", durationDays: 7, proofTypes: [.photo], status: .completed, participantsCount: 2500, imageUrl: nil, createdAt: Date().addingTimeInterval(-86400 * 30))
    ]
}
