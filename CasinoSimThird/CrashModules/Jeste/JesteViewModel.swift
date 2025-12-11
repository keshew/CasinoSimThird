import SwiftUI

class JesteViewModel: ObservableObject {
    @Published var coin = UserDefaultsManager.shared.coins
    @Published var bet: Int = 10
    @Published var lastWin: Int = 0
    
    @Published var cards: [CardState] = Array(repeating: CardState(isOpen: false, symbol: nil), count: 15)
    
    @Published var openedCount = 0
    @Published var gameStarted = false
    @Published var isAnimating = false
    
    enum CardSymbol: String, CaseIterable {
        case heartRed = "heartRed"
        case picBlack = "picBlack"
        case aBlack = "aBlack"
        case aRed = "aRed"
        case damaBlack = "damaBlack"
        case damaRed = "damaRed"
        case krestBlack = "krestBlack"
        case bubiRed = "bubiRed"
        
        var color: Color {
            switch self {
            case .heartRed, .aRed, .damaRed, .bubiRed: return .red
            default: return .black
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
        isAnimating = false
    }
    
    func selectCard(at index: Int) {
        guard gameStarted,
              !cards[index].isOpen,
              openedCount < 5,
              !isAnimating else { return }
        
        isAnimating = true
        
        let randomSymbol = CardSymbol.allCases.randomElement()!
        cards[index].isOpen = true
        cards[index].symbol = randomSymbol
        openedCount += 1
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.isAnimating = false
            
            if self.openedCount == 5 {
                self.finishRound()
            }
        }
    }
    
    private func finishRound() {
        let openedSymbols = cards.compactMap { $0.symbol }.suffix(5)
        let winAmount = calculateWinAmount(symbols: Array(openedSymbols))
        
        if winAmount > 0 {
            UserDefaultsManager.shared.addCoins(winAmount)
            UserDefaultsManager.shared.winGame()
        }
        coin = UserDefaultsManager.shared.coins
        lastWin = winAmount
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.resetGame()
        }
    }
    
    private func calculateWinAmount(symbols: [CardSymbol]) -> Int {
        for i in 0..<symbols.count {
            for j in i+1..<symbols.count {
                if symbols[i] == symbols[j] {
                    return bet * 10
                }
            }
        }
        
        for i in 0..<symbols.count-2 {
            if symbols[i] == symbols[i+1] && symbols[i+1] == symbols[i+2] {
                return bet * 15
            }
        }
        
        let colors = symbols.map { $0.color }
        if colors.allSatisfy({ $0 == colors[0] }) {
            return bet * 100
        }
        
        var alternating = true
        for i in 0..<symbols.count-1 {
            if symbols[i].color == symbols[i+1].color {
                alternating = false
                break
            }
        }
        if alternating {
            return bet / 2
        }
        
        return 0
    }
    
    private func resetGame() {
        cards = Array(repeating: CardState(isOpen: false, symbol: nil), count: 15)
        openedCount = 0
        gameStarted = false
        isAnimating = false
    }
}
