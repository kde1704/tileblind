import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
        
    var body: some View {
        
        let columns = [
            GridItem(),
            GridItem(),
            GridItem(),
            GridItem()
        ]
        
        let gamecolumns = [
            GridItem(),
            GridItem(),
            GridItem()
        ]
        
        
        
        VStack {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(ColorblindnessType.allCases, id: \.self) { item in
                    Button(action: {
                        viewModel.activeColorblindnessFilter = item
                    }) {
                        Text(item.strValue)
                            .frame(maxWidth: .infinity, minHeight: 40)
                            .background((viewModel.activeColorblindnessFilter == item) ? Color.orange : Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(4)
                    }
                    .contentShape(Rectangle())
                }
            }
            .padding()
            
            let gridcolors: [AugColor] = [
                AugColor.blue, AugColor.blue, AugColor.red,
                AugColor.green, AugColor.blue, AugColor.red,
                AugColor.red, AugColor.green, AugColor.blue
            ]
            
            LazyVGrid(columns: gamecolumns, spacing: 8) {
                ForEach(gridcolors.indices, id: \.self) { index in
                    let item = gridcolors[index]
                    Rectangle()
                        .fill(Color(item.colorValue(with: viewModel.activeColorblindnessFilter)))
                        .frame(maxWidth: .infinity, minHeight: 40)
                        .aspectRatio(1, contentMode: .fill)
                        .foregroundColor(.white)
                        .cornerRadius(4)
                }
            }
            .padding()
                    
        }
        .padding()
    }
}
