import UIKit

/// Crisp, tactile haptic feedback tuned for woodworking interactions.
final class HapticsManager {
    static let shared = HapticsManager()

    private let lightImpact = UIImpactFeedbackGenerator(style: .light)
    private let mediumImpact = UIImpactFeedbackGenerator(style: .medium)
    private let rigidImpact = UIImpactFeedbackGenerator(style: .rigid)
    private let selectionGen = UISelectionFeedbackGenerator()
    private let notificationGen = UINotificationFeedbackGenerator()

    private var lastCollisionTime: CFTimeInterval = 0

    var isEnabled: Bool {
        get {
            if UserDefaults.standard.object(forKey: "ZenBolts.hapticsEnabled") == nil {
                return true
            }
            return UserDefaults.standard.bool(forKey: "ZenBolts.hapticsEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "ZenBolts.hapticsEnabled")
        }
    }

    private init() {
        prepare()
    }

    func prepare() {
        lightImpact.prepare()
        mediumImpact.prepare()
        selectionGen.prepare()
    }

    func boltLift() {
        guard isEnabled else { return }
        selectionGen.selectionChanged()
        selectionGen.prepare()
    }

    func boltFasten() {
        guard isEnabled else { return }
        mediumImpact.impactOccurred(intensity: 0.72)
        mediumImpact.prepare()
    }

    func blockedTap() {
        guard isEnabled else { return }
        notificationGen.notificationOccurred(.warning)
        notificationGen.prepare()
    }

    func woodImpact(intensity: CGFloat) {
        guard isEnabled else { return }
        let now = CACurrentMediaTime()
        guard now - lastCollisionTime > 0.085 else { return }
        lastCollisionTime = now
        let clamped = max(0.25, min(0.85, intensity))
        lightImpact.impactOccurred(intensity: clamped)
    }

    func plankCleared() {
        guard isEnabled else { return }
        mediumImpact.impactOccurred(intensity: 0.65)
    }

    func keyUnlock() {
        guard isEnabled else { return }
        rigidImpact.impactOccurred(intensity: 0.85)
    }

    func frostShatter() {
        guard isEnabled else { return }
        lightImpact.impactOccurred(intensity: 0.9)
    }

    func drillOrExtract() {
        guard isEnabled else { return }
        rigidImpact.impactOccurred(intensity: 0.9)
    }

    func levelVictory() {
        guard isEnabled else { return }
        notificationGen.notificationOccurred(.success)
    }
}
