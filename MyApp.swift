import SwiftUI

@main
struct MyApp: App {
    var body: some Scene {
        
        WindowGroup {
            GeometryReader { proxy in
                ContentView(screenSize: proxy.size)
                    .preferredColorScheme(.dark)
            }
        }

    }
}
