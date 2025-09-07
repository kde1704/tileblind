import SwiftUI

struct GameTimer: View {
    let gameRunning: Bool
    let onTimeEnd: () -> Void
    
    @Binding var resetTrigger: Bool
    @State private var timeLeft = 120
    @State var timer = Timer.publish(every: 1.0, on: .main, in: .common).autoconnect()

    var body: some View {
        Text(gameRunning ? String(format: "%d:%02d", timeLeft / 60, timeLeft % 60) : "0:00")
            .font(.largeTitle)
            .fontWeight(.light)
            .onReceive(timer) { _ in
                if gameRunning {
                    if timeLeft > 0 {
                        timeLeft -= 1
                    } else {
                        onTimeEnd()
                        timer.upstream.connect().cancel()
                    }
                }
            }
            .onChange(of: resetTrigger) { _, newVal in
                if newVal {
                    timeLeft = 120
                    timer.upstream.connect().cancel()
                    timer = Timer.publish(every: 1.0, on: .main, in: .common).autoconnect()
                    resetTrigger = false
                }
            }
    }
}
