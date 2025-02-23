import SwiftUI

let bodyText: [ColorblindnessType: String] = [
    .Protanopia: "Protanopia is difficulty telling the difference between red and green hues. People who have this condition have deficient red-sensitive cone cells, the part of the eye which detects red light. They may see reds as being darker or similar to greens, and colors containing red may be viewed differently. It is an inherited condition and more common in males.",
    .Deuteranopia: "Deuteranopia is a type of color blindness that makes it hard to distinguish between green and red shades. This happens because the green-sensitive cone cells in the eye, which help detect green light, are missing or not working properly. As a result, greens may appear more like reds or browns, and colors with green in them can look different. Like other color vision deficiencies, it’s inherited and tends to affect more men than women.",
    .Tritanopia: "Tritanopia is a type of color blindness that makes it difficult to tell the difference between blue and yellow hues. This occurs because the blue-sensitive cone cells in the eye, which help detect blue light, are either missing or not functioning correctly. As a result, blues may appear greener, and yellows can look more like light gray or pink. Unlike other color vision deficiencies, Tritanopia is not linked to gender and can affect both men and women equally. It is often caused by genetic factors but can also result from eye conditions or aging.",
    .Achromatopsia: "Achromatopsia is a rare vision condition where people see the world mostly in shades of gray, black, and white. This happens because the cone cells in the eye, which detect color, do not work properly or are missing entirely. As a result, individuals with achromatopsia have difficulty distinguishing any colors and often experience sensitivity to bright light and poor vision in well-lit environments. It is typically an inherited condition caused by genetic mutations and affects both men and women equally. People with this condition often rely on their rod cells, which are more sensitive to light and motion but do not detect color."
]

struct InfoDialog: View {
    @State private var isHovering: Bool = false
    
    let colorblindnessType: ColorblindnessType
    let onExit: () -> Void
    
    var body: some View {
        ZStack {
            ZStack(alignment: .topLeading) {
                VStack {
                    Spacer()
                    Text(colorblindnessType.strValue)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding()
                    
                    Image(isHovering ? "Normal" : colorblindnessType.strValue)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .onHover { hovering in
                            withAnimation(.easeInOut(duration: 0.15)) {
                                isHovering = hovering
                            }
                        }
                        .cornerRadius(8)
                        .padding()
                    
                    Text("Hover for normal vision")
                        .font(.caption)
                        .fontWeight(.light)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Spacer()
                    Text(bodyText[colorblindnessType] ?? "").padding(30)
                }.frame(maxHeight: 900)
                    .background()
                    .cornerRadius(8)    
                
                Button(action: onExit) {
                    Image(systemName: "xmark")
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                }
                .buttonStyle(PlainButtonStyle())
                .padding()
            }.padding(50)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.opacity(0.75))
    }
}

struct Previews: PreviewProvider {
    static var previews: some View {
        let columns = Array(repeating: GridItem(), count: 2)

        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(ColorblindnessType.allCases, id: \.self) { item in
                if item != ColorblindnessType.Normal {
                    InfoDialog(colorblindnessType: item, onExit: {})
                }
            }
        }
        
    }
}
