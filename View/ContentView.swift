import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    
    var body: some View {
        let columns = Array(repeating: GridItem(), count: ColorblindnessType.allCases.count)
        let gamecolumns = Array(repeating: GridItem(), count: viewModel.currentGridSize)
        
        VStack {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(ColorblindnessType.allCases, id: \.self) { item in
                    Button(action: {
                        viewModel.activeColorblindnessFilter = item
                    }) {
                        Text(item.strValue)
                            .frame(maxWidth: .infinity, minHeight: 40)
                            .background(viewModel.activeColorblindnessFilter == item ? Color.orange : Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(4)
                    }
                    .contentShape(Rectangle())
                }
            }
            .padding()
            
            Text("Score")
                .font(.subheadline)
            Text("50")
                .font(.largeTitle)
            
            LazyVGrid(columns: gamecolumns, spacing: 8) {
                ForEach(viewModel.gridcolors.indices, id: \.self) { index in
                    GridCell(
                        index: index,
                        item: viewModel.gridcolors[index],
                        activeColorblindnessFilter: viewModel.activeColorblindnessFilter,
                        isSelected: viewModel.selectedSquare == index,
                        onTap: {
                            if viewModel.selectedSquare == index {
                                viewModel.selectedSquare = nil
                            } else if viewModel.selectedSquare == nil {
                                viewModel.selectedSquare = index
                            } 
                            else if viewModel.gridcolors[viewModel.selectedSquare!] == viewModel.gridcolors[index] {
                                viewModel.generateNewGrid()
                                viewModel.selectedSquare = nil
                                print(viewModel.gridcolors)
                            }
                        }
                    )
                }
            }
            .padding()
            .environmentObject(viewModel)
        }
        .padding()
        
        Text("Select the tiles with the most frequently occuring color")
            .font(.subheadline)
    }
}

