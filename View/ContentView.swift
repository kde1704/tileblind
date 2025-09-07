import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    private let audioPlayer = AudioPlayer()
    
    let screenSize: CGSize
    
    var body: some View {
        let columns = Array(repeating: GridItem(), count: ColorblindnessType.allCases.count)
        let gamecolumns = Array(repeating: GridItem(), count: viewModel.currentGridSize)
        
        ZStack{
            VStack {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(ColorblindnessType.allCases, id: \.self) { item in
                        VStack (spacing: 10) {
                            MenuButton(
                                textStr: item.strValue,
                                action: {
                                    viewModel.activeColorblindnessFilter = item
                                },
                                isSelected: item == viewModel.activeColorblindnessFilter
                            )
                            
                            /* A bit hacky */
                            let showInfo = item != ColorblindnessType.Normal && item == viewModel.activeColorblindnessFilter
                            Button(action: {
                                if showInfo {
                                    withAnimation(.easeInOut(duration: 0.35)) {
                                        viewModel.currentInfoDialog = item
                                    }
                                }
                            }) {
                                Image(systemName: "info.circle")
                                    .font(.system(size: 20))
                                    .foregroundColor(.gray.opacity(showInfo ? 1.0 : 0.0))
                            }
                            .buttonStyle(PlainButtonStyle())
                            .transition(.opacity.combined(with: .scale))
                        }
                    }
                }
                .padding()
                
                Spacer()
                
                GameTimer(
                    gameRunning: viewModel.gameRunning,
                    onTimeEnd: {
                        viewModel.endGame()
                    },
                    resetTrigger: $viewModel.resetTimer
                )            
                
                let gridSize = min(screenSize.width / 5 * 3, screenSize.height / 5 * 3)
                ZStack {
                    LazyVGrid(columns: gamecolumns, spacing: 8) {
                        ForEach(viewModel.gridcolors.indices, id: \.self) { index in
                            GridCell(
                                index: index,
                                item: viewModel.gridcolors[index],
                                activeColorblindnessFilter: viewModel.activeColorblindnessFilter,
                                isSelected: viewModel.selectedSquares.contains(index),
                                onTap: {
                                    if viewModel.gameRunning {
                                        if let i = viewModel.selectedSquares.firstIndex(of: index) {
                                            viewModel.selectedSquares.remove(at: i)
                                            audioPlayer.onTileDeselect()
                                        } else {
                                            viewModel.selectedSquares.append(index)
                                            audioPlayer.onTileSelect()
                                        }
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
                    .overlay {
                        if !viewModel.gameRunning {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.white.opacity(0.3))
                        }
                    }
                    .padding()
                    .environmentObject(viewModel)
                    
                    if !viewModel.gameRunning {
                        Button(action: {
                            viewModel.startGame()
                        }) {
                            Text("Start Game")
                                .padding(12)
                                .background(Color.black)
                                .foregroundColor(.white)
                                .cornerRadius(4)
                        }
                    }
                }
                .frame(width: gridSize, height: gridSize)
                
                HStack {
                    Spacer()
                    VStack {
                        Text("Score")
                            .font(.subheadline)
                        Text(String(viewModel.score))
                            .font(.largeTitle)
                            .fontWeight(.light)
                    }
                    
                    Spacer()
                    Divider().frame(maxHeight: 50)
                    Spacer()
                    
                    Text("Select the tiles with the most frequently occurring color")
                        .font(.subheadline)
                    Spacer()
                    
                }
                .frame(maxWidth: 600)
                .padding()
                
                if viewModel.gameRunning {
                    Button(action: {
                        viewModel.endGame()
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 24))
                            .foregroundColor(.blue)
                            .padding()
                    }
                    .buttonStyle(PlainButtonStyle())
                    .transition(.opacity.combined(with: .scale))
                }
                
                
                Spacer()
            }
            .padding()
            
            if viewModel.currentInfoDialog != nil {
                InfoDialog(
                    colorblindnessType: viewModel.currentInfoDialog!,
                    onExit: {
                        viewModel.currentInfoDialog = nil
                        
                    }
                )
            }
        }
    }
}

