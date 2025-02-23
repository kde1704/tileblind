import SwiftUI

struct GridCell: View {
    let index: Int
    let item: AugColor
    let activeColorblindnessFilter: ColorblindnessType
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        RoundedRectangle(cornerRadius: 4)
            .fill(Color(item.colorValue(with: activeColorblindnessFilter)))
            .frame(maxWidth: .infinity, minHeight: 40)
            .aspectRatio(1, contentMode: .fill)
            .overlay {
                if isSelected {
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.white, lineWidth: 2)
                }
            }
            .scaleEffect(isSelected ? 0.9 : 1.0)
            .animation(isSelected ? .easeIn(duration: 0.2) : .easeOut(duration: 0.2), value: isSelected)
            .onTapGesture {
                onTap()
            }
    }
}
