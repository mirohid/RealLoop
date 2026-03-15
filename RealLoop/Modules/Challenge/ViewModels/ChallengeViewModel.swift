import SwiftUI
import Combine

class ChallengeViewModel: ObservableObject {
    @Published var selectedChallenge: Challenge?
    @Published var newChallengeTitle: String = ""
    @Published var newChallengeDesc: String = ""
    @Published var durationDays: Int = 14
    @Published var selectedProofTypes: Set<ProofType> = [.video]
    
    func createChallenge() {
        // In a real app, this submits to Firebase via Repository
        let challenge = Challenge(
            id: UUID().uuidString,
            title: newChallengeTitle,
            desc: newChallengeDesc,
            creatorId: User.currentUser.id,
            durationDays: durationDays,
            proofTypes: Array(selectedProofTypes),
            status: .active,
            participantsCount: 1,
            imageUrl: nil,
            createdAt: Date()
        )
        print("Created Challenge: \(challenge.title)")
    }
}
