import SwiftUI

@main
struct SerenadeApp: App {
    @StateObject private var player = Player()

    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(player)
        }
    }
}
