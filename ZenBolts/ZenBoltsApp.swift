import SwiftUI

@main
struct ZenBoltsApp: App {
    @StateObject private var store = ZenStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
