import SwiftUI

struct HexagramListView: View {
    @State private var searchText = ""
    
    var filteredHexagrams: [Hexagram] {
        if searchText.isEmpty {
            return HexagramData.all
        } else {
            return HexagramData.all.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                "\($0.id)".contains(searchText)
            }
        }
    }
    
    let columns = [
        GridItem(.adaptive(minimum: 150), spacing: 20)
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 0.04, green: 0.04, blue: 0.1)
                    .ignoresSafeArea()
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(filteredHexagrams) { hexagram in
                            NavigationLink(destination: HexagramDetailView(hexagram: hexagram)) {
                                VStack {
                                    // Thumbnail
                                    Image(hexagram.imageName)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 140, height: 210) // 2:3 ratio
                                        .clipped()
                                        .cornerRadius(10)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                        )
                                    
                                    Text("#\(hexagram.id)")
                                        .font(.caption)
                                        .foregroundColor(.purple)
                                    
                                    Text(hexagram.title)
                                        .font(.caption)
                                        .fontWeight(.medium)
                                        .foregroundColor(.white)
                                        .multilineTextAlignment(.center)
                                        .lineLimit(2)
                                        .frame(height: 35)
                                }
                                .padding(10)
                                .background(Color(red: 0.08, green: 0.08, blue: 0.15))
                                .cornerRadius(15)
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Hexagrams")
            .searchable(text: $searchText, prompt: "Search hexagrams")
        }
        // Customize Navigation Bar
        .onAppear {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(red: 0.04, green: 0.04, blue: 0.1, alpha: 1.0)
            appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
            appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
            
            UINavigationBar.appearance().standardAppearance = appearance
            UINavigationBar.appearance().scrollEdgeAppearance = appearance
            UINavigationBar.appearance().compactAppearance = appearance
        }
    }
}
