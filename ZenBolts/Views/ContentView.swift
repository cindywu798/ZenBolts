import SwiftUI

enum ZenScreen: Equatable {
    case home
    case chapters
    case atelier
    case game(LevelBlueprint)
}

struct ContentView: View {
    @EnvironmentObject private var store: ZenStore
    @State private var screen: ZenScreen = .home
    @State private var showSettings = false

    var body: some View {
        ZStack {
            switch screen {
            case .home:
                TitleScreenView(
                    onPlayLevel: { bp in
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .game(bp)
                        }
                    },
                    onOpenChapters: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .chapters
                        }
                    },
                    onOpenAtelier: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .atelier
                        }
                    },
                    onOpenSettings: {
                        showSettings = true
                    }
                )
                .transition(.opacity)

            case .chapters:
                LevelSelectView(
                    onSelectLevel: { bp in
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .game(bp)
                        }
                    },
                    onBack: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .home
                        }
                    }
                )
                .transition(.opacity)

            case .atelier:
                WorkshopThemesView(
                    onBack: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .home
                        }
                    }
                )
                .transition(.opacity)

            case .game(let blueprint):
                GameScreenView(
                    blueprint: blueprint,
                    theme: store.selectedTheme,
                    onExitHome: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .home
                        }
                    },
                    onOpenChapters: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            screen = .chapters
                        }
                    }
                )
                .id(blueprint.id)
                .transition(.opacity)
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsSheetView()
                .environmentObject(store)
        }
    }
}
