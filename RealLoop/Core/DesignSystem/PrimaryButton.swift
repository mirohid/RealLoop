import SwiftUI

struct PrimaryButtonModifier: ViewModifier {
    var backgroundColor: Color = Color.fallbackPrimary
    var foregroundColor: Color = .white
    
    func body(content: Content) -> some View {
        content
            .font(Typography.headline)
            .padding()
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .cornerRadius(12)
            .shadow(color: backgroundColor.opacity(0.3), radius: 5, x: 0, y: 3)
    }
}

extension View {
    func primaryButtonStyle(backgroundColor: Color = Color.fallbackPrimary, foregroundColor: Color = .white) -> some View {
        self.modifier(PrimaryButtonModifier(backgroundColor: backgroundColor, foregroundColor: foregroundColor))
    }
}
