import SwiftUI


class TropicalViewModel: ObservableObject {
    @Published var coin = UserDefaultsManager.shared.coins
    @Published var bet: Int = 10
    @Published var lastWin: Int = 0
    
    @Published var openedCount = 0
    @Published var gameStarted = false
    @Published var currentMultiplier = 1.0
    @Published var isAnimating = false
    
    @Published var cards: [CardState] = Array(repeating: CardState(isOpen: false, symbol: nil), count: 25)
    
    enum CardSymbol: String, CaseIterable {
        case symbol1, symbol2, symbol3, symbol4, symbol5, symbol6, volcan
        
        var imageName: String {
            rawValue
        }
        
        var isVolcan: Bool {
            self == .volcan
        }
        
        var backgroundColors: [Color] {
            if isVolcan {
                return [
                    Color(red: 192/255, green: 43/255, blue: 43/255),
                    Color(red: 109/255, green: 18/255, blue: 19/255)
                ]
            } else {
                return [
                    Color(red: 236/255, green: 186/255, blue: 114/255),
                    Color(red: 198/255, green: 111/255, blue: 65/255)
                ]
            }
        }
    }
    
    struct CardState {
        var isOpen: Bool
        var symbol: CardSymbol?
    }
    
    func startGame() {
        guard !gameStarted, bet <= coin else { return }
        UserDefaultsManager.shared.startGame()
        UserDefaultsManager.shared.removeCoins(bet)
        coin = UserDefaultsManager.shared.coins
        
        gameStarted = true
        openedCount = 0
        currentMultiplier = 1.0
        isAnimating = false
    }
    
    func selectCard(at index: Int) {
        guard gameStarted,
              !cards[index].isOpen,
              openedCount < 8,
              !isAnimating else { return }
        
        isAnimating = true
        
        let isVolcan = Double.random(in: 0...1) < 0.5
        let randomSymbol: CardSymbol = isVolcan ? .volcan : CardSymbol.allCases.filter { !$0.isVolcan }.randomElement()!
        
        cards[index].isOpen = true
        cards[index].symbol = randomSymbol
        openedCount += 1
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.handleCardResult(symbol: randomSymbol)
        }
    }
    
    private func handleCardResult(symbol: CardSymbol) {
        if symbol.isVolcan {
            finishGameWithLoss()
        } else {
            currentMultiplier *= 5
            if openedCount >= 5 {
                finishGameWithWin()
            }
        }
        isAnimating = false
    }
    
    private func finishGameWithWin() {
        let winAmount = Int(Double(bet) * currentMultiplier)
        UserDefaultsManager.shared.addCoins(winAmount)
        coin = UserDefaultsManager.shared.coins
        UserDefaultsManager.shared.winGame()
        lastWin = winAmount
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.resetGame()
        }
    }
    
    private func finishGameWithLoss() {
        lastWin = 0
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.resetGame()
        }
    }
    
    private func resetGame() {
        cards = Array(repeating: CardState(isOpen: false, symbol: nil), count: 25)
        openedCount = 0
        gameStarted = false
        currentMultiplier = 1.0
        isAnimating = false
    }
}

