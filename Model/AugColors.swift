import SwiftUI

private let colors: [ColorblindnessType: [AugColor: UIColor]] = [
    .Normal: [
        .pink: UIColor(red: 229/255, green: 52/255, blue: 236/255, alpha: 1.0),
        .blue: UIColor(red: 31/255, green: 136/255, blue: 229/255, alpha: 1.0),
        .green: UIColor(red: 53/255, green: 236/255, blue: 63/255, alpha: 1.0),
        .lime: UIColor(red: 204/255, green: 204/255, blue: 26/255, alpha: 1.0),
        .teal: UIColor(red: 30/255, green: 148/255, blue: 131/255, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
    .Protanopia: [
        .pink: UIColor(red: 65/255, green: 133/255, blue: 255/255, alpha: 1.0),
        .blue: UIColor(red: 90/255, green: 129/255, blue: 224/255, alpha: 1.0),
        .green: UIColor(red: 230/255, green: 204/255, blue: 58/255, alpha: 1.0),
        .lime: UIColor(red: 222/255, green: 197/255, blue: 30/255, alpha: 1.0),
        .teal: UIColor(red: 136/255, green: 130/255, blue: 121/255, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
    .Deuteranopia: [
        .pink: UIColor(red: 91/255, green: 136/255, blue: 214/255, alpha: 1.0),
        .blue: UIColor(red: 46/255, green: 135/255, blue: 229/255, alpha: 1.0),
        .green: UIColor(red: 255/255, green: 194/255, blue: 87/255, alpha: 1.0),
        .lime: UIColor(red: 250/255, green: 186/255, blue: 45/255, alpha: 1.0),
        .teal: UIColor(red: 143/255, green: 127/255, blue: 137/255, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
    .Tritanopia: [
        .pink: UIColor(red: 212/255, green: 104/255, blue: 112/255, alpha: 1.0),
        .blue: UIColor(red: 1/255, green: 146/255, blue: 156/255, alpha: 1.0),
        .green: UIColor(red: 115/255, green: 219/255, blue: 238/255, alpha: 1.0),
        .lime: UIColor(red: 218/255, green: 188/255, blue: 203/255, alpha: 1.0),
        .teal: UIColor(red: 53/255, green: 143/255, blue: 154/255, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
    .Achromatopsia: [
        .pink: UIColor(red: 125/255, green: 125/255, blue: 125/255, alpha: 1.0),
        .blue: UIColor(red: 115/255, green: 115/255, blue: 115/255, alpha: 1.0),
        .green: UIColor(red: 161/255, green: 161/255, blue: 161/255, alpha: 1.0),
        .lime: UIColor(red: 183/255, green: 183/255, blue: 183/255, alpha: 1.0),
        .teal: UIColor(red: 106/255, green: 106/255, blue: 106/255, alpha: 1.0),
        .none: UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
    ],
]
private let defaultColor_: UIColor = UIColor(red: 0.0, green: 0.0, blue: 1.0, alpha: 1.0)

enum AugColor: CaseIterable {
    case none
    case pink
    case blue
    case green
    case lime
    case teal
        
    func colorValue(with filter: ColorblindnessType) -> UIColor {
        let color = colors[filter]?[self] ?? defaultColor_
        return color
    }
}
