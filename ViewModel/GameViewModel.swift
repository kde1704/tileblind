import SwiftUI

class GameViewModel: ObservableObject {
    @Published var winState: Bool = false
    @Published var activeColorblindnessFilter: ColorblindnessType = ColorblindnessType.Normal
    @Published var selectedSquare: Int? = nil
    
    @Published var currentGridSize: Int = 5
    
    @Published var gridcolors: [AugColor] = []
    
    var mostOccuringTileIndices: [Int] = []
    
    init() {
        generateNewGrid()
    }
    
    func generateNewGrid() {
        gridcolors.removeAll(keepingCapacity: true)
        let choices = AugColor.allCases.filter { $0 != .none}
        var choicesBins: [AugColor: [Int]] = Dictionary(uniqueKeysWithValues: AugColor.allCases.map{ ($0, []) })
        for i in 0..<currentGridSize * currentGridSize {
            if let x = choices.randomElement() {
                gridcolors.append(x)
                choicesBins[x]?.append(i)
            } else {
                NSLog("Error: Random choices failed in grid generation.")
            }
        }
        
        if let maxChoice = choicesBins.max(by: { $0.value.count < $1.value.count }) {
            let maxCount = maxChoice.value.count
            let maxima = choicesBins.filter { $0.value.count == maxCount }
            if maxima.count > 1 {
                /* Multiple maxima, must give a tile to one bin
                 and take from the other (WLOG give to the first one) */
                let firstKey = maxima.first!.key
                let secondKey = maxima[maxima.index(after: maxima.startIndex)].key
                if var secondArray = choicesBins[secondKey], !secondArray.isEmpty {
                    let rindex: Int = secondArray.popLast()!
                    gridcolors[rindex] = firstKey
                    choicesBins[secondKey] = secondArray
                    choicesBins[firstKey]?.append(rindex)
                    mostOccuringTileIndices = choicesBins[firstKey]!
                } else {
                    NSLog("Error: Second array is probably empty.")
                }
            } else {
                mostOccuringTileIndices = maxChoice.value    
            }
        }
    }
}


