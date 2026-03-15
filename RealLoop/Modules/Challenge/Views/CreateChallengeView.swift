import SwiftUI

struct CreateChallengeView: View {
    @StateObject private var viewModel = ChallengeViewModel()
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("CHALLENGE DETAILS").font(Typography.caption1)) {
                    TextField("e.g., 30 Day Yoga Streak", text: $viewModel.newChallengeTitle)
                        .padding(.vertical, 8)
                    
                    TextEditor(text: $viewModel.newChallengeDesc)
                        .frame(height: 100)
                        .overlay(
                            Text("Describe the rules and goals...")
                                .foregroundColor(.gray)
                                .opacity(viewModel.newChallengeDesc.isEmpty ? 1 : 0)
                                .padding(.horizontal, 4)
                                .padding(.top, 8)
                            , alignment: .topLeading
                        )
                }
                
                Section(header: Text("DURATION").font(Typography.caption1)) {
                    Stepper(value: $viewModel.durationDays, in: 1...90) {
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundColor(.rlPrimary)
                            Text("Total Days:")
                            Spacer()
                            Text("\(viewModel.durationDays)")
                                .font(Typography.headline)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section(header: Text("PROOF REQUIREMENTS").font(Typography.caption1),
                        footer: Text("Participants must provide at least one of the selected proof types to complete each daily milestone.")) {
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(ProofType.allCases, id: \.self) { type in
                            ProofTypeSelectionButton(
                                type: type,
                                isSelected: viewModel.selectedProofTypes.contains(type)
                            ) {
                                if viewModel.selectedProofTypes.contains(type) {
                                    if viewModel.selectedProofTypes.count > 1 {
                                        viewModel.selectedProofTypes.remove(type)
                                    }
                                } else {
                                    viewModel.selectedProofTypes.insert(type)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("New Challenge")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Cancel") { presentationMode.wrappedValue.dismiss() }.foregroundColor(.rlPrimary),
                trailing: Button("Create") {
                    viewModel.createChallenge()
                    presentationMode.wrappedValue.dismiss()
                }
                .font(Typography.headline)
                .foregroundColor(.rlPrimary)
            )
        }
    }
}

struct ProofTypeSelectionButton: View {
    let type: ProofType
    let isSelected: Bool
    let action: () -> Void
    
    var iconName: String {
        switch type {
        case .photo: return "camera.fill"
        case .video: return "video.fill"
        case .journal: return "text.alignleft"
        case .location: return "mappin.and.ellipse"
        }
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: iconName)
                    .font(.system(size: 24))
                Text(type.rawValue)
                    .font(Typography.subheadline.bold())
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? Color.rlPrimary.opacity(0.1) : Color.clear)
            .foregroundColor(isSelected ? .rlPrimary : .gray)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.rlPrimary : Color.gray.opacity(0.3), lineWidth: 2)
            )
            .cornerRadius(12)
        }
    }
}

#Preview {
    CreateChallengeView()
}
