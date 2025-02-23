import SwiftUI

struct GridCell: View {
    let index: Int
    let item: AugColor
    let activeColorblindnessFilter: ColorblindnessType
    let isSelected: Bool
    let onTap: () -> Void
    let onAnimComplete: () -> Void
    
    let transitionDuration: Double = 0.2
    let onAnimCompleteDelay: Double = 0.1
    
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
            .animation(
                isSelected ? .easeIn(duration: transitionDuration) : .easeOut(duration: transitionDuration), value: isSelected
            )
            .onTapGesture {
                onTap()
                DispatchQueue.main.asyncAfter(deadline: .now() + transitionDuration + onAnimCompleteDelay) {
                    onAnimComplete()
                }
            }
        
        
    }
}
