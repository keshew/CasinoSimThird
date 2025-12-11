import SwiftUI

class DiceViewModel: ObservableObject {
    @Published var coin = UserDefaultsManager.shared.coins
    @Published var bet: Int = 10
    @Published var lastWin: Int = 0
    
    @Published var dice1: Int = 1
    @Published var dice2: Int = 1
    
    @Published var isRolling: Bool = false
    @Published var rotationStep: Int = 0
    @Published var totalRotations: Int = 0
    
    private var finalDice1: Int = 1
    private var finalDice2: Int = 1
    
    func startRoll() {
        guard !isRolling, bet <= coin else { return }
        UserDefaultsManager.shared.startGame()
        UserDefaultsManager.shared.removeCoins(bet)
        coin = UserDefaultsManager.shared.coins
        
        finalDice1 = Int.random(in: 1...6)
        finalDice2 = Int.random(in: 1...6)
        
        totalRotations = Int.random(in: 5...7)
        rotationStep = 0
        isRolling = true
        
        runRollAnimation()
    }
    
    private func runRollAnimation() {
        guard rotationStep < totalRotations else {
            dice1 = finalDice1
            dice2 = finalDice2
            isRolling = false
            
            let multiplier = calculateMultiplier(d1: finalDice1, d2: finalDice2)
            let winAmount = bet * multiplier
            
            if winAmount > 0 {
                UserDefaultsManager.shared.addCoins(winAmount)
                UserDefaultsManager.shared.winGame()
            }
            coin = UserDefaultsManager.shared.coins
            lastWin = winAmount
            
            return
        }
        
        dice1 = Int.random(in: 1...6)
        dice2 = Int.random(in: 1...6)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            self.rotationStep += 1
            self.runRollAnimation()
        }
    }
    
    private func calculateMultiplier(d1: Int, d2: Int) -> Int {
        let sum = d1 + d2
        
        if sum == 3 || sum == 7 || sum == 12 {
            return 100
        }
        
        if d1 == d2 {
            return d1
        }
        
        if sum == 6 || sum == 9 {
            return 0
        }
        
        return 1
    }
}
