import Foundation

/// A wrapper for Firebase services.
/// Note: Firebase SDK needs to be installed via Swift Package Manager.
class FirebaseManager {
    static let shared = FirebaseManager()
    
    private init() {
        // FirebaseApp.configure() // Uncomment after adding SDK
    }
    
    // Auth, Firestore, and Storage references will go here
}
