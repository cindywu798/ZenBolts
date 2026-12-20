import SwiftUI
import SpriteKit

/// Adaptive SpriteKit container that keeps the 3:4 Hinoki pegboard crisp on every iPhone and iPad orientation.
struct BoardContainerView: UIViewRepresentable {
    let scene: ZenPhysicsScene
    let isPaused: Bool

    func makeUIView(context: Context) -> SKView {
        let skView = SKView()
        skView.allowsTransparency = true
        skView.backgroundColor = .clear
        skView.ignoresSiblingOrder = false
        skView.preferredFramesPerSecond = 120
        skView.presentScene(scene)
        return skView
    }

    func updateUIView(_ uiView: SKView, context: Context) {
        if uiView.scene !== scene {
            uiView.presentScene(scene)
        }
        uiView.isPaused = isPaused
    }
}
