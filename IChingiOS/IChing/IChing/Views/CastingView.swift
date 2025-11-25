import SwiftUI

struct LineData: Identifiable {
    let id = UUID()
    let value: Int
    let symbol: String
    let isChanging: Bool
    let type: String
}

struct CastingView: View {
    @State private var currentLines: [LineData] = []
    @State private var isFlipping = false
    @State private var showResult = false
    @State private var coins: [Int] = [0, 0, 0] // 0 = initial, 2 = tails, 3 = heads
    @State private var rotation = 0.0
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                Color(red: 0.04, green: 0.04, blue: 0.1)
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    // Header
                    Text("Cast the Coins")
                        .font(.custom("Cinzel-Bold", size: 32))
                        .foregroundColor(.white)
                        .padding(.top)
                    
                    // Hexagram Building Area
                    VStack(spacing: 10) {
                        ForEach(currentLines.reversed()) { line in
                            HStack {
                                if line.symbol == "⚋" {
                                    // Broken Line
                                    HStack(spacing: 20) {
                                        Rectangle()
                                            .fill(line.isChanging ? Color.purple : Color.white)
                                            .frame(width: 60, height: 12)
                                        Rectangle()
                                            .fill(line.isChanging ? Color.purple : Color.white)
                                            .frame(width: 60, height: 12)
                                    }
                                } else {
                                    // Solid Line
                                    Rectangle()
                                        .fill(line.isChanging ? Color.purple : Color.white)
                                        .frame(width: 140, height: 12)
                                }
                            }
                            .frame(height: 20)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                        
                        // Placeholder lines
                        ForEach(0..<(6 - currentLines.count), id: \.self) { _ in
                            Rectangle()
                                .fill(Color.white.opacity(0.1))
                                .frame(width: 140, height: 12)
                        }
                    }
                    .frame(height: 200)
                    .padding()
                    
                    // Coins Area
                    HStack(spacing: 20) {
                        ForEach(0..<3) { index in
                            CoinView(value: coins[index], isFlipping: isFlipping)
                        }
                    }
                    .padding()
                    
                    Spacer()
                    
                    // Action Button
                    Button(action: flipCoins) {
                        Text(currentLines.count >= 6 ? "View Result" : "Flip Coins")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(gradient: Gradient(colors: [Color(red: 0.4, green: 0.5, blue: 0.9), Color(red: 0.46, green: 0.29, blue: 0.64)]), startPoint: .leading, endPoint: .trailing)
                            )
                            .cornerRadius(15)
                            .shadow(color: Color.purple.opacity(0.5), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 30)
                    .disabled(isFlipping)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showResult, onDismiss: resetCasting) {
                if let hexagram = getResultHexagram() {
                    HexagramDetailView(hexagram: hexagram, changingLines: getChangingLines())
                }
            }
        }
    }
    
    func resetCasting() {
        currentLines = []
        coins = [0, 0, 0]
        isFlipping = false
    }
    
    func flipCoins() {
        if currentLines.count >= 6 {
            showResult = true
            return
        }
        
        isFlipping = true
        
        // Animate coins
        withAnimation(.easeInOut(duration: 0.5)) {
            rotation += 360
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            let tosses = [
                Int.random(in: 2...3),
                Int.random(in: 2...3),
                Int.random(in: 2...3)
            ]
            
            self.coins = tosses
            let sum = tosses.reduce(0, +)
            
            let lineData: LineData
            if sum == 6 {
                lineData = LineData(value: 6, symbol: "⚋", isChanging: true, type: "Old Yin")
            } else if sum == 7 {
                lineData = LineData(value: 7, symbol: "⚊", isChanging: false, type: "Young Yang")
            } else if sum == 8 {
                lineData = LineData(value: 8, symbol: "⚋", isChanging: false, type: "Young Yin")
            } else {
                lineData = LineData(value: 9, symbol: "⚊", isChanging: true, type: "Old Yang")
            }
            
            withAnimation(.spring()) {
                currentLines.append(lineData)
            }
            
            isFlipping = false
            
            if currentLines.count == 6 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    showResult = true
                }
            }
        }
    }
    
    func getResultHexagram() -> Hexagram? {
        let binaryString = currentLines.map { $0.symbol == "⚊" ? "1" : "0" }.reversed().joined()
        if let index = Int(binaryString, radix: 2) {
            return HexagramData.all.first(where: { $0.id == index + 1 })
        }
        return nil
    }
    
    func getChangingLines() -> [Int] {
        return currentLines.enumerated().compactMap { index, line in
            line.isChanging ? index + 1 : nil
        }
    }
}

struct CoinView: View {
    let value: Int // 0=none, 2=yin/tails, 3=yang/heads
    let isFlipping: Bool
    
    var body: some View {
        ZStack {
            Circle()
                .fill(LinearGradient(gradient: Gradient(colors: [Color.yellow, Color.orange]), startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 80, height: 80)
                .shadow(radius: 5)
            
            if value > 0 {
                Text(value == 3 ? "陽" : "陰")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
        }
        .rotation3DEffect(.degrees(isFlipping ? 1800 : 0), axis: (x: 1, y: 0, z: 0))
        .animation(isFlipping ? Animation.easeInOut(duration: 0.6) : nil, value: isFlipping)
    }
}
