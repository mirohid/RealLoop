import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Spacer()
                
                Text("RealLoop")
                    .font(Typography.titleDisplay)
                    .foregroundColor(.rlPrimary)
                
                Text("Join the viral challenge chain.")
                    .font(Typography.body)
                    .foregroundColor(.rlTextSecondary)
                
                VStack(spacing: 16) {
                    TextField("Email", text: $email)
                        .padding()
                        .background(Color.rlCardBackground)
                        .cornerRadius(12)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color.rlCardBackground)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                
                Button(action: {
                    // TODO: Implement Login Auth
                }) {
                    Text("Sign In")
                }
                .primaryButtonStyle()
                .padding(.horizontal)
                
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(.rlTextSecondary)
                    Button("Sign Up") {
                        // Navigate to Registration
                    }
                    .foregroundColor(.rlPrimary)
                    .fontWeight(.bold)
                }
                .font(Typography.subheadline)
                
                Spacer()
            }
            .background(Color.rlBackground.edgesIgnoringSafeArea(.all))
        }
    }
}

#Preview {
    LoginView()
}
