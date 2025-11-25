import SwiftUI

struct ContentView: View {
    init() {
        // Customize Tab Bar appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(red: 0.05, green: 0.05, blue: 0.1, alpha: 1.0)
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            CastingView()
                .tabItem {
                    Label("Cast", systemImage: "circle.circle")
                }
            
            HexagramListView()
                .tabItem {
                    Label("Browse", systemImage: "book")
                }
        }
        .accentColor(Color(red: 0.55, green: 0.36, blue: 0.96)) // Purple accent
    }
}
