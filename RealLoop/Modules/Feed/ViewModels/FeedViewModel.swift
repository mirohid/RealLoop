import Foundation
import Combine

class FeedViewModel: ObservableObject {
    @Published var activeChallenges: [Challenge] = []
    @Published var upcomingChallenges: [Challenge] = []
    @Published var completedChallenges: [Challenge] = []
    
    @Published var trendingChallenges: [Challenge] = []
    
    init() {
        loadDummyData()
    }
    
    func loadDummyData() {
        let allSamples = Challenge.samples
        
        self.activeChallenges = allSamples.filter { $0.status == .active }
        self.upcomingChallenges = allSamples.filter { $0.status == .upcoming }
        self.completedChallenges = allSamples.filter { $0.status == .completed }
        
        self.trendingChallenges = allSamples.shuffled()
    }
}
