import SwiftUI

enum ColorblindnessType: CaseIterable {
    case Normal
    case Protanopia
    case Deuteranopia
    case Tritanopia
    case Achromatopsia
    
    var strValue: String {
        switch self {
        case .Normal:
            return "Normal"
        case .Protanopia:
            return "Protanopia"
        case .Deuteranopia:
            return "Deuteranopia"
        case .Tritanopia:
            return "Tritanopia"
        case .Achromatopsia:
            return "Achromatopsia"
        }
    }
}
