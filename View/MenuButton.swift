import SwiftUI

struct MenuButton: View {
    let textStr: String
    let action: () -> Void
    let isSelected: Bool
        
    @State private var isHovering = false

    var body: some View {
        Button(action: action) {
            Text(textStr)
                .frame(maxWidth: .infinity, minHeight: 40)
                .background(Color.white.opacity(isSelected ? 1.0 : 0.05))
                .overlay {
                    if !isSelected {
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Color.white.opacity(isHovering ? 0.9 : 0.65), lineWidth: 2)
                    }
                }
                .foregroundColor(isSelected ? .black : .white)
                .cornerRadius(4)
        }
        .onHover { hover in
            withAnimation {
                isHovering = hover
            }
        }
        .contentShape(Rectangle())
        
    }
}

