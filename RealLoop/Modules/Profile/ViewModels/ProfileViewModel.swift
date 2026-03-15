import Foundation
import Combine

class ProfileViewModel: ObservableObject {
    @Published var user: User = User.currentUser
    @Published var completedChallenges: [Challenge] = []
    @Published var createdChallenges: [Challenge] = []
    
    init() {
        // Load mock data
        let allSamples = Challenge.samples
        self.completedChallenges = allSamples.filter { $0.status == .completed }
        self.createdChallenges = allSamples.filter { $0.creatorId == user.id }
    }
}
