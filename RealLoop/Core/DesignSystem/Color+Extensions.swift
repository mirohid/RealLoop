import SwiftUI

extension Color {
    static let rlPrimary = Color("rlPrimaryColor", bundle: nil) // We will use a fallback if not in asserts
    static let rlBackground = Color("rlBackgroundColor", bundle: nil)
    static let rlCardBackground = Color("rlCardBackgroundColor", bundle: nil)
    static let rlTextPrimary = Color.primary
    static let rlTextSecondary = Color.secondary
    
    // Fallback definitions in case Asset catalog is not populated yet
    static let fallbackPrimary = Color(red: 242/255, green: 102/255, blue: 34/255) // Bright Orange
    static let fallbackBackground = Color(UIColor.systemGroupedBackground)
    static let fallbackCard = Color(UIColor.secondarySystemGroupedBackground)
}
