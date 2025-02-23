import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    private var audioPlayer = AudioPlayer()
    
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
            Text(String(viewModel.score))
                .font(.largeTitle)
            
            LazyVGrid(columns: gamecolumns, spacing: 8) {
                ForEach(viewModel.gridcolors.indices, id: \.self) { index in
                    GridCell(
                        index: index,
                        item: viewModel.gridcolors[index],
                        activeColorblindnessFilter: viewModel.activeColorblindnessFilter,
                        isSelected: viewModel.selectedSquares.contains(index),
                        onTap: {
                            if let i = viewModel.selectedSquares.firstIndex(of: index) {
                                viewModel.selectedSquares.remove(at: i)
                                audioPlayer.onTileDeselect()
                            } else {
                                viewModel.selectedSquares.append(index)
                                audioPlayer.onTileSelect()
                            }
                        },
                        onAnimComplete: {
                            if viewModel.isWinning {
                                viewModel.incrementScore()
                                viewModel.generateNewGrid()
                                viewModel.selectedSquares.removeAll()
                                audioPlayer.onRightAnswer()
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

