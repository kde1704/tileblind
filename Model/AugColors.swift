import SwiftUI

private let colors: [ColorblindnessType: [AugColor: UIColor]] = [
    .Normal: [
        .red: UIColor(red: 1.0, green: 0.0, blue: 0.0, alpha: 1.0),
        .green: UIColor(red: 0.0, green: 1.0, blue: 0.0, alpha: 1.0),
        .blue: UIColor(red: 0.0, green: 0.0, blue: 1.0, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
    .Deuteranomaly: [
        .red: UIColor(red: 1.0, green: 2.0, blue: 0.0, alpha: 1.0),
        .green: UIColor(red: 0.0, green: 1.0, blue: 0.0, alpha: 1.0),
        .blue: UIColor(red: 0.0, green: 0.1, blue: 1.0, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
]
private let defaultColor_: UIColor = UIColor(red: 0.0, green: 0.0, blue: 1.0, alpha: 1.0)

enum AugColor {
    case none
    case red
    case green
    case blue
        
    func colorValue(with filter: ColorblindnessType) -> UIColor {
        let color = colors[filter]?[self] ?? defaultColor_
        return color
    }
}
