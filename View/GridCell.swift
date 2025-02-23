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
                        .stroke(Color.orange, lineWidth: 2)
                }
            }
            .onTapGesture {
                onTap()
            }
    }
}
