import SwiftUI

class GameViewModel: ObservableObject {
    @Published var winState: Bool = false
    @Published var activeColorblindnessFilter: ColorblindnessType = ColorblindnessType.Normal
    @Published var selectedSquare: Int? = nil
    
    @Published var currentGridSize: Int = 3
    
    @Published var gridcolors: [AugColor] = [
        AugColor.blue, AugColor.blue, AugColor.red,
        AugColor.green, AugColor.blue, AugColor.red,
        AugColor.red, AugColor.green, AugColor.blue
    ]
    
    func generateNewGrid() {
        gridcolors.removeAll(keepingCapacity: true)
        for _ in 0..<currentGridSize * currentGridSize {
            let choices = [AugColor.blue, AugColor.green, AugColor.red]
            if let x = choices.randomElement() {
                gridcolors.append(x)
            }
        }
    }
}


