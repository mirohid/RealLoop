import MapKit
import SwiftUI
import Combine

struct Location: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let challenge: Challenge
}

class MapViewModel: ObservableObject {
    @Published var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Default SF
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    @Published var nearbyLocations: [Location] = []
    
    init() {
        loadDummyLocations()
    }
    
    func loadDummyLocations() {
        // Generating some dummy points near SF based on our sample challenges
        guard let challenge = Challenge.samples.first else { return }
        
        self.nearbyLocations = [
            Location(name: "Dolores Park Run", coordinate: CLLocationCoordinate2D(latitude: 37.7597, longitude: -122.4271), challenge: challenge),
            Location(name: "Embarcadero Sprint", coordinate: CLLocationCoordinate2D(latitude: 37.7955, longitude: -122.3937), challenge: challenge),
            Location(name: "Golden Gate Hike", coordinate: CLLocationCoordinate2D(latitude: 37.8199, longitude: -122.4783), challenge: challenge)
        ]
    }
}
