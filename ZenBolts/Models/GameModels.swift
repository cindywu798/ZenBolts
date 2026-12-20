import Foundation
import CoreGraphics

// MARK: - Materials & Shapes

enum PlankMaterial: String, Codable, CaseIterable, Hashable {
    case hinoki
    case cedar
    case walnut
    case urushi
    case indigo
    case matcha
    case kurogane

    var isMetal: Bool { self == .kurogane }

    var density: CGFloat {
        switch self {
        case .kurogane: return 2.4
        case .walnut:   return 1.25
        case .urushi:   return 1.15
        case .indigo:   return 1.1
        case .cedar:    return 1.0
        case .matcha:   return 1.0
        case .hinoki:   return 0.92
        }
    }

    var displayName: String {
        switch self {
        case .hinoki:   return "Hinoki Cypress"
        case .cedar:    return "Warm Cedar"
        case .walnut:   return "Dark Walnut"
        case .urushi:   return "Urushi Lacquer"
        case .indigo:   return "Aizome Indigo"
        case .matcha:   return "Matcha Lacquer"
        case .kurogane: return "Kurogane Iron"
        }
    }
}

enum PlankShapeKind: String, Codable, Hashable {
    case bar
    case plate
    case lBracket
    case tBar
}

// MARK: - Geometric Blueprint Types

struct LocalPoint: Codable, Hashable {
    let x: Double
    let y: Double

    var cgPoint: CGPoint { CGPoint(x: x, y: y) }
}

struct LocalRect: Codable, Hashable {
    let x: Double
    let y: Double
    let width: Double
    let height: Double
}

struct BoardHoleSpec: Codable, Identifiable, Hashable {
    let id: String
    let x: Double
    let y: Double
    let initiallyLocked: Bool

    var cgPoint: CGPoint { CGPoint(x: x, y: y) }
}

struct BoltSpec: Codable, Identifiable, Hashable {
    let id: String
    let holeId: String
    let frostCount: Int
}

struct PlankSpec: Codable, Identifiable, Hashable {
    let id: String
    let shape: PlankShapeKind
    let material: PlankMaterial
    let zLayer: Int
    let x: Double
    let y: Double
    let width: Double
    let height: Double
    let rotation: Double
    let localHoles: [LocalPoint]
    let rects: [LocalRect]
    let keyTargetHoleId: String?
}

struct LevelBlueprint: Identifiable, Hashable {
    let number: Int
    let chapter: Int
    let title: String
    let subtitle: String
    let holes: [BoardHoleSpec]
    let bolts: [BoltSpec]
    let planks: [PlankSpec]
    let parMoves: Int
    let parSeconds: Int
    let isDaily: Bool
    let dailyDateKey: String?

    var id: String {
        if let key = dailyDateKey { return "daily-\(key)" }
        return "level-\(number)"
    }

    var hasKeys: Bool {
        holes.contains { $0.initiallyLocked }
    }

    var hasIron: Bool {
        planks.contains { $0.material.isMetal }
    }

    var hasFrost: Bool {
        bolts.contains { $0.frostCount > 0 }
    }

    var isNightmare: Bool {
        chapter >= 5
    }

    var difficultyBadge: String? {
        switch chapter {
        case 5: return "Expert"
        case 6: return "Nightmare"
        default: return nil
        }
    }
}

// MARK: - Chapters & Themes

struct ChapterInfo: Identifiable, Hashable {
    let id: Int
    let roman: String
    let title: String
    let subtitle: String
    let mechanicBadge: String
    let levelRange: ClosedRange<Int>

    var isMasterTier: Bool { id >= 5 }

    static let all: [ChapterInfo] = [
        ChapterInfo(
            id: 1,
            roman: "I",
            title: "Hinoki Courtyard",
            subtitle: "Layered cypress, cedar hinges, and gentle balance.",
            mechanicBadge: "Classic Joinery",
            levelRange: 1...9
        ),
        ChapterInfo(
            id: 2,
            roman: "II",
            title: "Brass & Key Workshop",
            subtitle: "Drop key-inlaid beams to open sealed brass sockets.",
            mechanicBadge: "Keys & Locks",
            levelRange: 10...18
        ),
        ChapterInfo(
            id: 3,
            roman: "III",
            title: "Kurogane Forge",
            subtitle: "Heavy forged iron beams add counterweight and grit.",
            mechanicBadge: "Forged Iron",
            levelRange: 19...27
        ),
        ChapterInfo(
            id: 4,
            roman: "IV",
            title: "Winter Frost Sanctuary",
            subtitle: "Shatter frosted bolts by releasing surrounding timber.",
            mechanicBadge: "Frosted Bolts",
            levelRange: 28...36
        ),
        ChapterInfo(
            id: 5,
            roman: "V",
            title: "Master's Crucible",
            subtitle: "Razor-thin 2-socket openings, buried sockets, and interlocking traps.",
            mechanicBadge: "Expert",
            levelRange: 37...45
        ),
        ChapterInfo(
            id: 6,
            roman: "VI",
            title: "Abyssal Joinery",
            subtitle: "Up to 12 beams, 18 bolts, and 6-layer frost chains — zero wasted moves.",
            mechanicBadge: "Nightmare",
            levelRange: 46...54
        )
    ]
}

enum BoardTheme: String, Codable, CaseIterable, Identifiable {
    case hinokiStudio
    case kyotoCedar
    case midnightUrushi

    var id: String { rawValue }

    var title: String {
        switch self {
        case .hinokiStudio:   return "Hinoki Studio"
        case .kyotoCedar:     return "Kyoto Cedar"
        case .midnightUrushi: return "Midnight Urushi"
        }
    }

    var subtitle: String {
        switch self {
        case .hinokiStudio:   return "Sunlit Japanese cypress and warm washi linen."
        case .kyotoCedar:     return "Toasted temple cedar with antique brass joinery."
        case .midnightUrushi: return "Deep charcoal lacquer board with gold kintsugi accents."
        }
    }

    var requiredStars: Int {
        switch self {
        case .hinokiStudio:   return 0
        case .kyotoCedar:     return 18
        case .midnightUrushi: return 45
        }
    }
}

// MARK: - Boosters & Progress Records

enum BoosterTool: String, CaseIterable, Identifiable {
    case undo
    case drill
    case extract
    case hint

    var id: String { rawValue }

    var title: String {
        switch self {
        case .undo:    return "Undo"
        case .drill:   return "Drill"
        case .extract: return "Extract"
        case .hint:    return "Hint"
        }
    }

    var systemImage: String {
        switch self {
        case .undo:    return "arrow.uturn.backward"
        case .drill:   return "circle.dotted.and.circle"
        case .extract: return "wrench.and.screwdriver"
        case .hint:    return "sparkles"
        }
    }

    var coinCost: Int {
        switch self {
        case .undo:    return 15
        case .drill:   return 35
        case .extract: return 40
        case .hint:    return 25
        }
    }

    var shortHelp: String {
        switch self {
        case .undo:    return "Rewind your last bolt move."
        case .drill:   return "Tap open wood on the board to drill a new socket."
        case .extract: return "Tap any unfrosted bolt to remove it permanently."
        case .hint:    return "Reveal a smart move toward clearing the board."
        }
    }
}

struct LevelRecord: Codable, Hashable {
    var stars: Int
    var bestMoves: Int
    var bestSeconds: Int
}

struct GameHUDState: Equatable {
    var moves: Int = 0
    var remainingPlanks: Int = 0
    var totalPlanks: Int = 0
    var canUndo: Bool = false
    var activeMode: ActiveInteractionMode = .normal
    var statusBanner: String? = nil
    var hasMovedOnce: Bool = false
    var boostersUsed: Int = 0
    var isWon: Bool = false
    var isDeadlocked: Bool = false
}

enum ActiveInteractionMode: Equatable {
    case normal
    case drill
    case extract
}
