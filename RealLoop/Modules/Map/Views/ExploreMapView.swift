import SwiftUI
import MapKit

struct ExploreMapView: View {
    @StateObject private var viewModel = MapViewModel()
    @State private var selectedLocation: Location?
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottom) {
                Map(coordinateRegion: $viewModel.region, annotationItems: viewModel.nearbyLocations) { location in
                    MapAnnotation(coordinate: location.coordinate) {
                        Button(action: {
                            selectedLocation = location
                        }) {
                            VStack {
                                Image(systemName: "flame.fill")
                                    .foregroundColor(.white)
                                    .padding(8)
                                    .background(Color.rlPrimary)
                                    .clipShape(Circle())
                                    .shadow(radius: 5)
                            }
                        }
                    }
                }
                .edgesIgnoringSafeArea(.all)
                
                if let location = selectedLocation {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(location.name)
                                .font(Typography.title3)
                            
                            Spacer()
                            
                            Button(action: {
                                selectedLocation = nil
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                                    .font(.title2)
                            }
                        }
                        
                        Text(location.challenge.title)
                            .font(Typography.subheadline)
                            .foregroundColor(.rlTextSecondary)
                        
                        Button(action: {}) {
                            Text("View Challenge")
                        }
                        .primaryButtonStyle()
                    }
                    .padding()
                    .background(Color.rlCardBackground)
                    .cornerRadius(16)
                    .padding()
                    .shadow(radius: 10)
                    .transition(.move(edge: .bottom))
                    .animation(.spring(), value: selectedLocation != nil)
                }
            }
            .navigationTitle("Explore Nearby")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ExploreMapView()
}
