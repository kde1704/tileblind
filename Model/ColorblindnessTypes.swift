import SwiftUI

enum ColorblindnessType: CaseIterable {
    case Normal
    case Deuteranomaly
    case Protanomaly
    case Protanopia
    case Deuteranopia
    case Tritanopia
    case Tritanomaly
    case Achromatopsia
    
    var strValue: String {
        switch self {
        case .Normal:
            return "Normal"
        case .Deuteranomaly:
            return "Deuteranomaly"
        case .Protanomaly:
            return "Protanomaly"
        case .Protanopia:
            return "Protanopia"
        case .Deuteranopia:
            return "Deuteranopia"
        case .Tritanopia:
            return "Tritanopia"
        case .Tritanomaly:
            return "Tritanomaly"
        case .Achromatopsia:
            return "Achromatopsia"
        }
    }
}
