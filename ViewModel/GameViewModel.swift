import SwiftUI

class GameViewModel: ObservableObject {
    @Published var winState: Bool = false
    @Published var activeColorblindnessFilter: ColorblindnessType = ColorblindnessType.Normal

}


