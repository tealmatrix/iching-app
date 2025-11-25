import SwiftUI

struct HexagramDetailView: View {
    let hexagram: Hexagram
    var changingLines: [Int] = []
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.04, blue: 0.1)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 25) {
                    // Header
                    VStack(spacing: 5) {
                        Text("#\(hexagram.id)")
                            .font(.title2)
                            .foregroundColor(.purple)
                        
                        Text(hexagram.title.uppercased())
                            .font(.custom("Cinzel-Bold", size: 28))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 30)
                    
                    // Quote
                    Text(hexagram.quote)
                        .font(.body)
                        .italic()
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    // Card Image
                    // Using 2:3 aspect ratio as requested
                    Image(hexagram.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: 320)
                        .cornerRadius(15)
                        .shadow(color: .purple.opacity(0.3), radius: 20, x: 0, y: 10)
                        .padding(.vertical)
                    
                    // Changing Lines (if any)
                    if !changingLines.isEmpty {
                        VStack(spacing: 10) {
                            Text("CHANGING LINES")
                                .font(.headline)
                                .foregroundColor(.purple)
                            
                            Text("Lines \(changingLines.map(String.init).joined(separator: ", ")) are changing")
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                    
                    // Cast Again Button
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Text("Cast Again")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple.opacity(0.3))
                            .cornerRadius(15)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.purple, lineWidth: 1)
                            )
                    }
                    .padding(.horizontal, 40)
                    .padding(.top, 20)
                    
                    Spacer(minLength: 50)
                }
            }
        }
    }
}
