import SwiftUI

class GameViewModel: ObservableObject {
    @Published var firstTimeRunning: Bool = true
    @Published var gameRunning: Bool = false
    @Published var activeColorblindnessFilter: ColorblindnessType = ColorblindnessType.Normal
    @Published var selectedSquares: [Int] = []
    @Published var score: Int = 0
    @Published var currentGridSize: Int = 3
    @Published var gridcolors: [AugColor] = []
    
    var mostOccuringTileIndices: [Int] = []
    var isWinning: Bool {
        selectedSquares.sorted() == mostOccuringTileIndices.sorted()
    }
    
    var resetTimer: Bool = false
    
    @Published var currentInfoDialog: ColorblindnessType? = nil
    
    init() {
        generateNewGrid()
    }
    
    func startGame() {
        withAnimation(.easeInOut(duration: 0.35)) {
            gameRunning = true
            score = 0
            currentGridSize = 3
            firstTimeRunning = false
            generateNewGrid()
            resetTimer = true
        }
    }
    
    func endGame() {
        withAnimation(.easeInOut(duration: 0.35)) {
            gameRunning = false
            resetTimer = false
            selectedSquares.removeAll()
        }
    }
    
    func incrementScore() {
        score += 1
        if score == 5 {
            currentGridSize = 4
        }
        if score == 10 {
            currentGridSize = 5
        }
        if score == 20 {
            currentGridSize = 6
        }
    }
    
    func generateNewGrid() {
        gridcolors.removeAll(keepingCapacity: true)
        let choices = AugColor.allCases.filter { $0 != .none}
        var choicesBins: [AugColor: [Int]] = Dictionary(uniqueKeysWithValues: AugColor.allCases.map{ ($0, []) })
        for i in 0..<currentGridSize * currentGridSize {
            guard let x = choices.randomElement() else {
                NSLog("Error: Random choices failed in grid generation.")
                return
            }
            gridcolors.append(x)
            choicesBins[x]?.append(i)
        }
        
        if let maxChoice = choicesBins.max(by: { $0.value.count < $1.value.count }) {
            let maxCount = maxChoice.value.count
            let maxima = choicesBins.filter { $0.value.count == maxCount }
            if maxima.count > 1 {
                /* Multiple maxima, must give a tile to one bin
                 and take from the other (WLOG give to the first one) */
                let firstKey = maxima.first!.key
                let secondKey = maxima[maxima.index(after: maxima.startIndex)].key
                guard var secondArray = choicesBins[secondKey], !secondArray.isEmpty else {
                    NSLog("Error: Second array is probably empty.")
                    return
                }
                
                let rindex: Int = secondArray.popLast()!
                gridcolors[rindex] = firstKey
                choicesBins[secondKey] = secondArray
                choicesBins[firstKey]?.append(rindex)
                mostOccuringTileIndices = choicesBins[firstKey]!
            } else {
                mostOccuringTileIndices = maxChoice.value    
            }
        }
    }
}


