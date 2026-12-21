import Foundation

/// Deterministic SplitMix64 PRNG for cross-version UTC Daily Zen Challenge parity.
struct SplitMix64RNG {
    private var state: UInt64

    init(seed: UInt64) {
        self.state = seed == 0 ? 0x9E37_79B9_7F4A_7C15 : seed
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }

    mutating func nextInt(upperBound: Int) -> Int {
        guard upperBound > 0 else { return 0 }
        return Int(next() % UInt64(upperBound))
    }
}

enum LevelCatalog {
    static let campaign: [LevelBlueprint] = [
        makeLevel01(),
        makeLevel02(),
        makeLevel03(),
        makeLevel04(),
        makeLevel05(),
        makeLevel06(),
        makeLevel07(),
        makeLevel08(),
        makeLevel09(),
        makeLevel10(),
        makeLevel11(),
        makeLevel12(),
        makeLevel13(),
        makeLevel14(),
        makeLevel15(),
        makeLevel16(),
        makeLevel17(),
        makeLevel18(),
        makeLevel19(),
        makeLevel20(),
        makeLevel21(),
        makeLevel22(),
        makeLevel23(),
        makeLevel24(),
        makeLevel25(),
        makeLevel26(),
        makeLevel27(),
        makeLevel28(),
        makeLevel29(),
        makeLevel30(),
        makeLevel31(),
        makeLevel32(),
        makeLevel33(),
        makeLevel34(),
        makeLevel35(),
        makeLevel36(),
        makeLevel37(),
        makeLevel38(),
        makeLevel39(),
        makeLevel40(),
        makeLevel41(),
        makeLevel42(),
        makeLevel43(),
        makeLevel44(),
        makeLevel45(),
        makeLevel46(),
        makeLevel47(),
        makeLevel48(),
        makeLevel49(),
        makeLevel50(),
        makeLevel51(),
        makeLevel52(),
        makeLevel53(),
        makeLevel54(),
    ]

    private static func makeLevel01() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -80.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 80.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -80.0, y: -35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 80.0, y: -35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -45.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 45.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: -125.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 65.0, width: 204.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: -35.0, width: 204.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 1,
            chapter: 1,
            title: "First Unwind",
            subtitle: "Tap a brass bolt, then tap an open wooden socket.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 6,
            parSeconds: 35,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel02() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -90.0, y: 80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 90.0, y: 80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: -70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -90.0, y: -70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 90.0, y: -70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -85.0, y: 155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 85.0, y: 155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -150.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 80.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: 5.0, width: 194.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: -70.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 2,
            chapter: 1,
            title: "Twin Beams",
            subtitle: "Unpin one end and watch cedar swing under gravity.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 8,
            parSeconds: 45,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel03() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -95.0, y: 110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 95.0, y: 110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -95.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 95.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 0.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -50.0, y: -140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 50.0, y: -140.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: 110.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 1, x: -95.0, y: 30.0, width: 204.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 1, x: 95.0, y: 30.0, width: 204.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .matcha, zLayer: 2, x: 0.0, y: -50.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 3,
            chapter: 1,
            title: "Pendulum Gate",
            subtitle: "Release overlapping beams to reveal hidden sockets.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 6,
            parSeconds: 35,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel04() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -100.0, y: 0.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 0.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 100.0, y: 0.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 0.0, y: -115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -85.0, y: 95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 85.0, y: 95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -85.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 85.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -95.0, y: 170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 95.0, y: 170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -95.0, y: -170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 95.0, y: -170.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 0.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: 0.0, width: 274.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: 95.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0), LocalPoint(x: 0.0, y: 20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .indigo, zLayer: 2, x: 0.0, y: -95.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0), LocalPoint(x: 0.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 4,
            chapter: 1,
            title: "Cedar Cross",
            subtitle: "A shared brass bolt can anchor multiple layers at once.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 11,
            parSeconds: 60,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel05() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 110.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -50.0, y: 10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 50.0, y: 10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -105.0, y: 10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 105.0, y: 10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -75.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 75.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -115.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 115.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -170.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .matcha, zLayer: 0, x: 0.0, y: 125.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 1, x: -80.0, y: 67.5, width: 173.71, height: 34.0, rotation: -1.08991, localHoles: [LocalPoint(x: -64.86, y: 0.0), LocalPoint(x: 64.86, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 173.71, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 1, x: 80.0, y: 67.5, width: 173.71, height: 34.0, rotation: -2.05168, localHoles: [LocalPoint(x: -64.86, y: 0.0), LocalPoint(x: 64.86, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 173.71, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 2, x: 0.0, y: 10.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -50.0, y: 0.0), LocalPoint(x: 50.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .cedar, zLayer: 0, x: 0.0, y: -95.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 5,
            chapter: 1,
            title: "Bamboo Bridge",
            subtitle: "Clear the upper span before dismantling the supports.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 10,
            parSeconds: 55,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel06() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -115.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 115.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -75.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 75.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -75.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -75.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 75.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 75.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -115.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 115.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -110.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -55.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 0.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 55.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 110.0, y: 198.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: -57.5, y: 130.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0), LocalPoint(x: -17.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 3, x: 57.5, y: 130.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0), LocalPoint(x: 17.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: 55.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 0, x: -75.0, y: 17.5, width: 269.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -112.5, y: 0.0), LocalPoint(x: 112.5, y: 0.0), LocalPoint(x: -37.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 269.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 0, x: 75.0, y: 17.5, width: 269.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -112.5, y: 0.0), LocalPoint(x: 112.5, y: 0.0), LocalPoint(x: -37.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 269.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: -95.0, width: 274.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0), LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 6,
            chapter: 1,
            title: "Torii Frame",
            subtitle: "Traditional timber joinery in warm vermilion lacquer.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 14,
            parSeconds: 84,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel07() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -42.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 42.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -42.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 42.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -105.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 105.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -42.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -42.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 42.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 42.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -105.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 105.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -110.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -55.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 0.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 55.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 110.0, y: 195.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .hinoki, zLayer: 0, x: 0.0, y: 15.0, width: 130.0, height: 80.0, rotation: 0.0, localHoles: [LocalPoint(x: -42.0, y: 20.0), LocalPoint(x: 42.0, y: 20.0), LocalPoint(x: -42.0, y: -20.0), LocalPoint(x: 42.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 130.0, height: 80.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: -52.5, y: 115.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0), LocalPoint(x: 10.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .urushi, zLayer: 2, x: 52.5, y: 115.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0), LocalPoint(x: -10.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 3, x: -42.0, y: 10.0, width: 254.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -25.0, y: 0.0), LocalPoint(x: 15.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 3, x: 42.0, y: 10.0, width: 254.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -25.0, y: 0.0), LocalPoint(x: 15.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .matcha, zLayer: 1, x: 0.0, y: -95.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -42.0, y: 0.0), LocalPoint(x: 42.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 7,
            chapter: 1,
            title: "Shoji Lattice",
            subtitle: "Unbolt the center plaque to open space beneath.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 16,
            parSeconds: 96,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel08() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: 0.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 115.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -115.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -85.0, y: 105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 85.0, y: 105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -85.0, y: -80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 85.0, y: -80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -110.0, y: -160.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: -170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 110.0, y: -160.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 110.0, y: 175.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 77.5, width: 169.0, height: 34.0, rotation: 1.5708, localHoles: [LocalPoint(x: -62.5, y: 0.0), LocalPoint(x: 62.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 169.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 1, x: 57.5, y: 15.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .matcha, zLayer: 2, x: 0.0, y: -47.5, width: 169.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -62.5, y: 0.0), LocalPoint(x: 62.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 169.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 3, x: -57.5, y: 15.0, width: 159.0, height: 34.0, rotation: 3.14159, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: 105.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 0, x: 0.0, y: -80.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 8,
            chapter: 1,
            title: "Windmill Joinery",
            subtitle: "Four arms balanced around a central cypress pivot.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 12,
            parSeconds: 60,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel09() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -90.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 30.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -90.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 90.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -30.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 90.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -45.0, y: 170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 75.0, y: 170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -115.0, y: -160.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 0.0, y: -165.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 115.0, y: -160.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 115.0, y: 130.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .lBracket, material: .cedar, zLayer: 0, x: -60.0, y: 85.0, width: 160.0, height: 160.0, rotation: 0.0, localHoles: [LocalPoint(x: -30.0, y: 30.0), LocalPoint(x: 90.0, y: 30.0), LocalPoint(x: -30.0, y: -90.0)], rects: [LocalRect(x: 30.0, y: 30.0, width: 160.0, height: 34.0), LocalRect(x: -30.0, y: -30.0, width: 34.0, height: 160.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .indigo, zLayer: 1, x: 60.0, y: -55.0, width: 160.0, height: 160.0, rotation: 3.14159, localHoles: [LocalPoint(x: -30.0, y: 30.0), LocalPoint(x: 90.0, y: 30.0), LocalPoint(x: -30.0, y: -90.0)], rects: [LocalRect(x: 30.0, y: 30.0, width: 160.0, height: 34.0), LocalRect(x: -30.0, y: -30.0, width: 34.0, height: 160.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 75.0, width: 240.98, height: 34.0, rotation: -0.41822, localHoles: [LocalPoint(x: -98.49, y: 0.0), LocalPoint(x: 98.49, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 240.98, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .urushi, zLayer: 3, x: 0.0, y: -45.0, width: 240.98, height: 34.0, rotation: -0.41822, localHoles: [LocalPoint(x: -98.49, y: 0.0), LocalPoint(x: 98.49, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 240.98, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 1, x: 15.0, y: 170.0, width: 164.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 9,
            chapter: 1,
            title: "Courtyard Mastery",
            subtitle: "Interlocking L-brackets seal the hinoki courtyard.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 10,
            parSeconds: 55,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel10() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -90.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 90.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -90.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 90.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -90.0, y: -70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 90.0, y: -70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: -70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -95.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 95.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: -155.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: 120.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: "h10"),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 25.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -70.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .matcha, zLayer: 2, x: 0.0, y: -22.5, width: 139.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -47.5, y: 0.0), LocalPoint(x: 47.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 139.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 10,
            chapter: 2,
            title: "The Brass Key",
            subtitle: "Drop the key-bearing plank to unlock the sealed brass socket.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 11,
            parSeconds: 60,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel11() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -85.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 85.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -100.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 100.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -100.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 100.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -55.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 55.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: 185.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: 135.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: "h10"),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 45.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .indigo, zLayer: 1, x: -100.0, y: -15.0, width: 164.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .indigo, zLayer: 1, x: 100.0, y: -15.0, width: 164.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 2, x: 0.0, y: -75.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 11,
            chapter: 2,
            title: "Hidden Socket",
            subtitle: "Release the cedar latch first to gain breathing room.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 9,
            parSeconds: 50,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel12() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -105.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: -10.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 10.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 105.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -105.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 105.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -45.0, y: 5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 45.0, y: 5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -55.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 55.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 60.0, y: 155.0, initiallyLocked: true),
            BoardHoleSpec(id: "h12", x: -55.0, y: 185.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: -57.5, y: 125.0, width: 139.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -47.5, y: 0.0), LocalPoint(x: 47.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 139.0, height: 34.0)], keyTargetHoleId: "h11"),
            PlankSpec(id: "p2", shape: .bar, material: .matcha, zLayer: 2, x: 57.5, y: 65.0, width: 139.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -47.5, y: 0.0), LocalPoint(x: 47.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 139.0, height: 34.0)], keyTargetHoleId: "h12"),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 0, x: -105.0, y: 30.0, width: 234.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .hinoki, zLayer: 0, x: 105.0, y: 0.0, width: 174.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -65.0, y: 0.0), LocalPoint(x: 65.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 174.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -65.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: 5.0, width: 134.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -45.0, y: 0.0), LocalPoint(x: 45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 134.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 12,
            chapter: 2,
            title: "Double Latch",
            subtitle: "Two inlaid brass keys unlock twin workshop sockets.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 12,
            parSeconds: 60,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel13() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -95.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -95.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 95.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 95.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -95.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 95.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -95.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -32.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 32.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 95.0, y: 195.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .lBracket, material: .urushi, zLayer: 1, x: -72.5, y: 96.05, width: 135.0, height: 150.0, rotation: 0.0, localHoles: [LocalPoint(x: -22.5, y: 28.95), LocalPoint(x: 72.5, y: 28.95), LocalPoint(x: -22.5, y: -81.05)], rects: [LocalRect(x: 25.0, y: 28.95, width: 135.0, height: 34.0), LocalRect(x: -22.5, y: -26.05, width: 34.0, height: 150.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .cedar, zLayer: 2, x: 72.5, y: 96.05, width: 150.0, height: 135.0, rotation: -1.5708, localHoles: [LocalPoint(x: -28.95, y: 22.5), LocalPoint(x: 81.05, y: 22.5), LocalPoint(x: -28.95, y: -72.5)], rects: [LocalRect(x: 26.05, y: 22.5, width: 150.0, height: 34.0), LocalRect(x: -28.95, y: -25.0, width: 34.0, height: 135.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 15.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -85.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: "h12"),
            PlankSpec(id: "p5", shape: .bar, material: .indigo, zLayer: 2, x: 0.0, y: -35.0, width: 144.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -50.0, y: 0.0), LocalPoint(x: 50.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 144.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 13,
            chapter: 2,
            title: "Lantern Frame",
            subtitle: "Delicate wooden frame cradling a glowing courtyard lantern.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 11,
            parSeconds: 66,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel14() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -65.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 65.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -105.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: 65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -65.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 65.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -105.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 105.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -110.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -38.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 38.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 110.0, y: 198.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: 140.0, width: 174.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -65.0, y: 0.0), LocalPoint(x: 65.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 174.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: -52.5, y: 65.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 3, x: 52.5, y: 65.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 0, x: -65.0, y: 17.5, width: 289.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -122.5, y: 0.0), LocalPoint(x: 122.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 289.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 0, x: 65.0, y: 17.5, width: 289.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -122.5, y: 0.0), LocalPoint(x: 122.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 289.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 2, x: 0.0, y: -105.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -65.0, y: 0.0), LocalPoint(x: 65.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h12"),
        ]
        return LevelBlueprint(
            number: 14,
            chapter: 2,
            title: "Pagoda Eaves",
            subtitle: "Three stacked timber tiers balanced on twin columns.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 11,
            parSeconds: 66,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel15() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -100.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 100.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -100.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 100.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -75.0, y: -135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 75.0, y: -135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -125.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 125.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -105.0, y: -185.0, initiallyLocked: true),
            BoardHoleSpec(id: "h11", x: 105.0, y: -185.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: 35.0, width: 313.07, height: 34.0, rotation: -0.73282, localHoles: [LocalPoint(x: -134.54, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 134.54, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 313.07, height: 34.0)], keyTargetHoleId: "h10"),
            PlankSpec(id: "p2", shape: .bar, material: .indigo, zLayer: 1, x: 0.0, y: 35.0, width: 313.07, height: 34.0, rotation: 0.73282, localHoles: [LocalPoint(x: -134.54, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 134.54, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 313.07, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 125.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 0, x: 0.0, y: -55.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: "h11"),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 2, x: 0.0, y: -135.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 15,
            chapter: 2,
            title: "Kintsugi Seam",
            subtitle: "Golden lacquer fractures meet at a central pin.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 9,
            parSeconds: 50,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel16() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -70.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 70.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -45.0, y: -15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 45.0, y: -15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -45.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 45.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -105.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -105.0, y: -125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 105.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 105.0, y: -125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -110.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -38.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 38.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 110.0, y: 196.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .urushi, zLayer: 2, x: 0.0, y: 107.58, width: 180.0, height: 125.0, rotation: 0.0, localHoles: [LocalPoint(x: -70.0, y: 17.42), LocalPoint(x: 70.0, y: 17.42), LocalPoint(x: 0.0, y: -67.58)], rects: [LocalRect(x: 0.0, y: 17.42, width: 180.0, height: 34.0), LocalRect(x: 0.0, y: -25.08, width: 34.0, height: 125.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .plate, material: .hinoki, zLayer: 0, x: 0.0, y: -35.0, width: 140.0, height: 80.0, rotation: 0.0, localHoles: [LocalPoint(x: -45.0, y: 20.0), LocalPoint(x: 45.0, y: 20.0), LocalPoint(x: -45.0, y: -20.0), LocalPoint(x: 45.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 140.0, height: 80.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 1, x: -105.0, y: -42.5, width: 209.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -82.5, y: 0.0), LocalPoint(x: 82.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 209.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 1, x: 105.0, y: -42.5, width: 209.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -82.5, y: 0.0), LocalPoint(x: 82.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 209.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 2, x: 0.0, y: -125.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h14"),
        ]
        return LevelBlueprint(
            number: 16,
            chapter: 2,
            title: "Tea House Door",
            subtitle: "Clear the wooden transom to unseal the sliding screen.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 14,
            parSeconds: 84,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel17() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -105.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 105.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -105.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -105.0, y: -30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 105.0, y: -30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -105.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 105.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -55.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -55.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 55.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 55.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 0.0, y: 185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -105.0, y: -175.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 105.0, y: -175.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -105.0, y: 185.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 105.0, y: 185.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 130.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h16"),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: 50.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: -30.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -110.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .indigo, zLayer: 0, x: -55.0, y: 10.0, width: 284.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -120.0, y: 0.0), LocalPoint(x: 120.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 284.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .matcha, zLayer: 0, x: 55.0, y: 10.0, width: 284.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -120.0, y: 0.0), LocalPoint(x: 120.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 284.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 17,
            chapter: 2,
            title: "Locksmith's Knot",
            subtitle: "Unlock both sockets in sequence to unwind the center.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 18,
            parSeconds: 90,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel18() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -100.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 100.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -100.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -100.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 100.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 100.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -75.0, y: -150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 75.0, y: -150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -55.0, y: 85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 55.0, y: 85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 0.0, y: -195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -115.0, y: 185.0, initiallyLocked: true),
            BoardHoleSpec(id: "h14", x: 115.0, y: 185.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .walnut, zLayer: 2, x: 0.0, y: 115.23, width: 240.0, height: 145.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 19.77), LocalPoint(x: 100.0, y: 19.77), LocalPoint(x: 0.0, y: -85.23)], rects: [LocalRect(x: 0.0, y: 19.77, width: 240.0, height: 34.0), LocalRect(x: 0.0, y: -32.73, width: 34.0, height: 145.0)], keyTargetHoleId: "h13"),
            PlankSpec(id: "p2", shape: .lBracket, material: .hinoki, zLayer: 1, x: -76.27, y: -0.21, width: 140.0, height: 155.0, rotation: 0.0, localHoles: [LocalPoint(x: -23.73, y: 30.21), LocalPoint(x: 76.27, y: 30.21), LocalPoint(x: -23.73, y: -84.79)], rects: [LocalRect(x: 26.27, y: 30.21, width: 140.0, height: 34.0), LocalRect(x: -23.73, y: -27.29, width: 34.0, height: 155.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .cedar, zLayer: 0, x: 76.27, y: -0.21, width: 155.0, height: 140.0, rotation: -1.5708, localHoles: [LocalPoint(x: -30.21, y: 23.73), LocalPoint(x: 84.79, y: 23.73), LocalPoint(x: -30.21, y: -76.27)], rects: [LocalRect(x: 27.29, y: 23.73, width: 155.0, height: 34.0), LocalRect(x: -30.21, y: -26.27, width: 34.0, height: 140.0)], keyTargetHoleId: "h14"),
            PlankSpec(id: "p4", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -85.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .indigo, zLayer: 1, x: 0.0, y: -150.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 18,
            chapter: 2,
            title: "Workshop Trial",
            subtitle: "T-bar, brackets, and twin keys test your joinery eye.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 12,
            parSeconds: 65,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel19() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -100.0, y: 105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 100.0, y: 105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -100.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 100.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 0.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -70.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 70.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: 175.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -95.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 95.0, y: -145.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: 105.0, width: 244.0, height: 38.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 38.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 0, x: -100.0, y: 25.0, width: 204.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 0, x: 100.0, y: 25.0, width: 204.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: -55.0, width: 244.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -100.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 100.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 244.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: 25.0, width: 184.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -70.0, y: 0.0), LocalPoint(x: 70.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 184.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 19,
            chapter: 3,
            title: "First Iron",
            subtitle: "Forged Kurogane iron swings heavily and resists shortcuts.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 9,
            parSeconds: 50,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel20() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -105.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 105.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -105.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -60.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 60.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -55.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 55.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -75.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 75.0, y: -155.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .kurogane, zLayer: 2, x: 0.0, y: 90.15, width: 250.0, height: 165.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 24.85), LocalPoint(x: 105.0, y: 24.85), LocalPoint(x: 0.0, y: -100.15)], rects: [LocalRect(x: 0.0, y: 24.85, width: 250.0, height: 36.0), LocalRect(x: 0.0, y: -37.65, width: 36.0, height: 165.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 0, x: -105.0, y: 20.0, width: 234.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: "h10"),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 0, x: 105.0, y: 20.0, width: 234.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -75.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .matcha, zLayer: 1, x: 0.0, y: -10.0, width: 164.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 20,
            chapter: 3,
            title: "Anvil Counterweight",
            subtitle: "Balance the heavy cast-iron T-beam against wooden struts.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 9,
            parSeconds: 50,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel21() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: 0.0, y: 150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: -105.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 105.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -75.0, y: 70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 75.0, y: 70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -95.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 95.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -95.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -100.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 100.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -95.0, y: -170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 95.0, y: -170.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .kurogane, zLayer: 2, x: -52.5, y: 70.0, width: 235.38, height: 34.0, rotation: -2.15155, localHoles: [LocalPoint(x: -95.69, y: 0.0), LocalPoint(x: 95.69, y: 0.0), LocalPoint(x: 12.34, y: -18.81)], rects: [LocalRect(x: 0.0, y: 0.0, width: 235.38, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .kurogane, zLayer: 1, x: 52.5, y: 70.0, width: 235.38, height: 34.0, rotation: -0.99004, localHoles: [LocalPoint(x: -95.69, y: 0.0), LocalPoint(x: 95.69, y: 0.0), LocalPoint(x: 12.34, y: 18.81)], rects: [LocalRect(x: 0.0, y: 0.0, width: 235.38, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: -10.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .hinoki, zLayer: 0, x: 0.0, y: 70.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -95.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: -52.5, width: 129.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 129.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 21,
            chapter: 3,
            title: "Blacksmith Truss",
            subtitle: "Triangular braces lock each apex until two bolts yield.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 13,
            parSeconds: 65,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel22() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -45.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 45.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -45.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 45.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -105.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 105.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -45.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -45.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 45.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 45.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -105.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 105.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -110.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -55.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 0.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 55.0, y: 196.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 110.0, y: 196.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: 15.0, width: 136.0, height: 80.0, rotation: 0.0, localHoles: [LocalPoint(x: -45.0, y: 20.0), LocalPoint(x: 45.0, y: 20.0), LocalPoint(x: -45.0, y: -20.0), LocalPoint(x: 45.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 136.0, height: 80.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 2, x: -52.5, y: 120.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0), LocalPoint(x: 7.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 3, x: 52.5, y: 120.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0), LocalPoint(x: -7.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 1, x: -45.0, y: 10.0, width: 264.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -25.0, y: 0.0), LocalPoint(x: 15.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .indigo, zLayer: 1, x: 45.0, y: 10.0, width: 264.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -25.0, y: 0.0), LocalPoint(x: 15.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -100.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -45.0, y: 0.0), LocalPoint(x: 45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h17"),
        ]
        return LevelBlueprint(
            number: 22,
            chapter: 3,
            title: "Iron & Lacquer",
            subtitle: "A forged iron heart bound beneath four lacquer ribs.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 16,
            parSeconds: 96,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel23() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -115.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 115.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -75.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 75.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -75.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -75.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 75.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 75.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -115.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 115.0, y: -105.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -110.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -55.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 0.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 55.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 110.0, y: 198.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .kurogane, zLayer: 2, x: -57.5, y: 135.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0), LocalPoint(x: -17.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 3, x: 57.5, y: 135.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0), LocalPoint(x: 17.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 1, x: 0.0, y: 60.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 0, x: -75.0, y: 15.0, width: 284.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -120.0, y: 0.0), LocalPoint(x: 120.0, y: 0.0), LocalPoint(x: -45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 284.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 0, x: 75.0, y: 15.0, width: 284.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -120.0, y: 0.0), LocalPoint(x: 120.0, y: 0.0), LocalPoint(x: -45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 284.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -105.0, width: 274.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0), LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: "h16"),
        ]
        return LevelBlueprint(
            number: 23,
            chapter: 3,
            title: "Bell Tower",
            subtitle: "Free the temple rafters before releasing the iron bell beam.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 16,
            parSeconds: 96,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel24() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: 0.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 110.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -110.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -65.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 65.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -95.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 95.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -105.0, y: 150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 105.0, y: 150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -110.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 110.0, y: -85.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: 55.0, y: 90.0, width: 199.56, height: 34.0, rotation: -0.7854, localHoles: [LocalPoint(x: -77.78, y: 0.0), LocalPoint(x: 77.78, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 199.56, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: 55.0, y: -20.0, width: 199.56, height: 34.0, rotation: -2.35619, localHoles: [LocalPoint(x: -77.78, y: 0.0), LocalPoint(x: 77.78, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 199.56, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 2, x: -55.0, y: -20.0, width: 199.56, height: 34.0, rotation: 2.35619, localHoles: [LocalPoint(x: -77.78, y: 0.0), LocalPoint(x: 77.78, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 199.56, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .matcha, zLayer: 1, x: -55.0, y: 90.0, width: 199.56, height: 34.0, rotation: 0.7854, localHoles: [LocalPoint(x: -77.78, y: 0.0), LocalPoint(x: 77.78, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 199.56, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 0, x: 0.0, y: 35.0, width: 174.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -65.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 65.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 174.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: -145.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 24,
            chapter: 3,
            title: "Samurai Crest",
            subtitle: "A four-sided crest pinned around a cast-iron emblem.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 12,
            parSeconds: 60,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel25() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -100.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 20.0, y: 120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -100.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 100.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -20.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 100.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -35.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 35.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -80.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 80.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -105.0, y: -170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 105.0, y: -170.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -110.0, y: -90.0, initiallyLocked: true),
            BoardHoleSpec(id: "h14", x: 110.0, y: 125.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .lBracket, material: .kurogane, zLayer: 1, x: -70.91, y: 86.52, width: 160.0, height: 170.0, rotation: 0.0, localHoles: [LocalPoint(x: -29.09, y: 33.48), LocalPoint(x: 90.91, y: 33.48), LocalPoint(x: -29.09, y: -96.52)], rects: [LocalRect(x: 30.91, y: 33.48, width: 160.0, height: 34.0), LocalRect(x: -29.09, y: -31.52, width: 34.0, height: 170.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .kurogane, zLayer: 1, x: 70.91, y: -66.52, width: 160.0, height: 170.0, rotation: 3.14159, localHoles: [LocalPoint(x: -29.09, y: 33.48), LocalPoint(x: 90.91, y: 33.48), LocalPoint(x: -29.09, y: -96.52)], rects: [LocalRect(x: 30.91, y: 33.48, width: 160.0, height: 34.0), LocalRect(x: -29.09, y: -31.52, width: 34.0, height: 170.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: 75.0, width: 263.32, height: 34.0, rotation: -0.42285, localHoles: [LocalPoint(x: -109.66, y: 0.0), LocalPoint(x: 109.66, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 263.32, height: 34.0)], keyTargetHoleId: "h13"),
            PlankSpec(id: "p4", shape: .bar, material: .hinoki, zLayer: 3, x: 0.0, y: -55.0, width: 263.32, height: 34.0, rotation: -0.42285, localHoles: [LocalPoint(x: -109.66, y: 0.0), LocalPoint(x: 109.66, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 263.32, height: 34.0)], keyTargetHoleId: "h14"),
            PlankSpec(id: "p5", shape: .bar, material: .cedar, zLayer: 0, x: 0.0, y: 15.0, width: 114.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -35.0, y: 0.0), LocalPoint(x: 35.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 114.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: 180.0, width: 204.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 25,
            chapter: 3,
            title: "Double Forge",
            subtitle: "Two forged iron brackets embrace an inlaid key bar.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 13,
            parSeconds: 65,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel26() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -115.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 115.0, y: 115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -115.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 115.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -115.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 115.0, y: 30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -85.0, y: -135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 85.0, y: -135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -95.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 95.0, y: 180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -105.0, y: -190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 105.0, y: -190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 0.0, y: -190.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: 115.0, width: 274.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .walnut, zLayer: 0, x: -115.0, y: 30.0, width: 214.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .walnut, zLayer: 0, x: 115.0, y: 30.0, width: 214.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .hinoki, zLayer: 1, x: 0.0, y: 30.0, width: 274.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: -55.0, width: 274.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: "h15"),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 0, x: 0.0, y: 30.0, width: 214.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: -135.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 26,
            chapter: 3,
            title: "Bridge of Uji",
            subtitle: "Layered river-bridge girders pinned across three depths.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 15,
            parSeconds: 75,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel27() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -45.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 45.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -45.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 45.0, y: -10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -105.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 105.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -105.0, y: -90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 105.0, y: -90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 0.0, y: -90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -90.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 90.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -55.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 55.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 0.0, y: -205.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -115.0, y: 30.0, initiallyLocked: true),
            BoardHoleSpec(id: "h16", x: 115.0, y: 30.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: 20.0, width: 138.0, height: 102.0, rotation: 0.0, localHoles: [LocalPoint(x: -45.0, y: 30.0), LocalPoint(x: 45.0, y: 30.0), LocalPoint(x: -45.0, y: -30.0), LocalPoint(x: 45.0, y: -30.0), LocalPoint(x: 0.0, y: 30.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 138.0, height: 102.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .tBar, material: .walnut, zLayer: 2, x: 0.0, y: 124.61, width: 250.0, height: 130.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 15.39), LocalPoint(x: 105.0, y: 15.39), LocalPoint(x: 0.0, y: -74.61)], rects: [LocalRect(x: 0.0, y: 15.39, width: 250.0, height: 34.0), LocalRect(x: 0.0, y: -29.61, width: 34.0, height: 130.0)], keyTargetHoleId: "h15"),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 1, x: -105.0, y: 25.0, width: 274.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 1, x: 105.0, y: 25.0, width: 274.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -90.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .urushi, zLayer: 0, x: 0.0, y: -155.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: "h16"),
        ]
        return LevelBlueprint(
            number: 27,
            chapter: 3,
            title: "Master Smith",
            subtitle: "Master the balance of iron weight and wooden grace.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 15,
            parSeconds: 75,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel28() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -90.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 90.0, y: 125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -95.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 95.0, y: 25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -95.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 95.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -85.0, y: 185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 85.0, y: 185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: -160.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 1),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 125.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .indigo, zLayer: 1, x: 0.0, y: 25.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: -75.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -25.0, width: 144.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -50.0, y: 0.0), LocalPoint(x: 50.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 144.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 28,
            chapter: 4,
            title: "First Frost",
            subtitle: "Drop any plank to shatter the winter frost off sealed bolts.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 10,
            parSeconds: 55,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel29() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -95.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 95.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -95.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 95.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -95.0, y: -35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: -35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 95.0, y: -35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -95.0, y: -120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 95.0, y: -120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 0.0, y: -120.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: 190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -75.0, y: -185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 75.0, y: -185.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 1),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 2),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 140.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: 55.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .indigo, zLayer: 2, x: 0.0, y: -35.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -120.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 0, x: 0.0, y: -77.5, width: 129.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 129.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 29,
            chapter: 4,
            title: "Icicle Pendulum",
            subtitle: "Thaw the upper ice first, then let gravity break the deeper seal.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 12,
            parSeconds: 65,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel30() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -95.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 95.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -95.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 20.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -95.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 95.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 95.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -20.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -75.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -75.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 75.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: 185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -110.0, y: -195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 110.0, y: -195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 0.0, y: -195.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 2),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 1),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: 130.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: "h14"),
            PlankSpec(id: "p2", shape: .lBracket, material: .hinoki, zLayer: 1, x: -66.25, y: 11.25, width: 155.0, height: 155.0, rotation: 0.0, localHoles: [LocalPoint(x: -28.75, y: 28.75), LocalPoint(x: 86.25, y: 28.75), LocalPoint(x: -28.75, y: -86.25), LocalPoint(x: 46.25, y: 28.75)], rects: [LocalRect(x: 28.75, y: 28.75, width: 155.0, height: 34.0), LocalRect(x: -28.75, y: -28.75, width: 34.0, height: 155.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .indigo, zLayer: 0, x: 66.25, y: 11.25, width: 155.0, height: 155.0, rotation: -1.5708, localHoles: [LocalPoint(x: -28.75, y: 28.75), LocalPoint(x: 86.25, y: 28.75), LocalPoint(x: -28.75, y: -86.25), LocalPoint(x: -28.75, y: -46.25)], rects: [LocalRect(x: 28.75, y: 28.75, width: 155.0, height: 34.0), LocalRect(x: -28.75, y: -28.75, width: 34.0, height: 155.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -75.0, width: 234.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -95.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 95.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 234.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -145.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 30,
            chapter: 4,
            title: "Snow on Hinoki",
            subtitle: "Warm cedar drops both unlock brass and melt winter frost.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 14,
            parSeconds: 75,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel31() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -115.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 115.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -75.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 75.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -75.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -75.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 75.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 75.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -115.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 115.0, y: -100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -110.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -55.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 0.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 55.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 110.0, y: 198.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 1),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 2),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 2, x: -57.5, y: 140.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0), LocalPoint(x: -17.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 3, x: 57.5, y: 140.0, width: 159.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.5, y: 0.0), LocalPoint(x: 57.5, y: 0.0), LocalPoint(x: 17.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 159.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 1, x: 0.0, y: 60.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .kurogane, zLayer: 0, x: -75.0, y: 20.0, width: 284.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -120.0, y: 0.0), LocalPoint(x: 120.0, y: 0.0), LocalPoint(x: -40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 284.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 0, x: 75.0, y: 20.0, width: 284.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -120.0, y: 0.0), LocalPoint(x: 120.0, y: 0.0), LocalPoint(x: -40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 284.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 2, x: 0.0, y: -100.0, width: 274.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -115.0, y: 0.0), LocalPoint(x: 115.0, y: 0.0), LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 274.0, height: 34.0)], keyTargetHoleId: "h15"),
        ]
        return LevelBlueprint(
            number: 31,
            chapter: 4,
            title: "Frozen Torii",
            subtitle: "Snow blankets the sanctuary gate above forged iron columns.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 13,
            parSeconds: 78,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel32() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -90.0, y: 150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 90.0, y: 150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -105.0, y: 80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 105.0, y: 80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -90.0, y: 10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 90.0, y: 10.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -105.0, y: -60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 105.0, y: -60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -90.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 90.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: 80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 0.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -60.0, y: -190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 60.0, y: -190.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 2),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 1),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 3),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 150.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: 80.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .matcha, zLayer: 2, x: 0.0, y: 10.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .indigo, zLayer: 1, x: 0.0, y: -60.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -130.0, width: 224.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -90.0, y: 0.0), LocalPoint(x: 90.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 224.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: 10.0, width: 184.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -70.0, y: 0.0), LocalPoint(x: 70.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 184.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 32,
            chapter: 4,
            title: "Cedar Avalanche",
            subtitle: "Each falling beam cracks the next frozen fastener below.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 15,
            parSeconds: 75,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel33() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -105.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 105.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -105.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: 40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -105.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 105.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -105.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 105.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -60.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -60.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 60.0, y: 130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 60.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 0.0, y: 185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -65.0, y: -190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 65.0, y: -190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -120.0, y: -5.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 120.0, y: -5.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 1),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 2),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 130.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h16"),
            PlankSpec(id: "p2", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: 40.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -50.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 1, x: 0.0, y: -130.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 0, x: -60.0, y: 0.0, width: 304.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -130.0, y: 0.0), LocalPoint(x: 130.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 304.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 0, x: 60.0, y: 0.0, width: 304.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -130.0, y: 0.0), LocalPoint(x: 130.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 304.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 33,
            chapter: 4,
            title: "Winter Lattice",
            subtitle: "Weave around locked sockets and frozen intersections.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 19,
            parSeconds: 95,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel34() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -70.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 70.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -105.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -42.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -105.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 105.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 105.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 42.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 0.0, y: -65.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -85.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 85.0, y: -145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -55.0, y: 90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 55.0, y: 90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -110.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -38.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 38.0, y: 198.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 110.0, y: 198.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 1),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 2),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .urushi, zLayer: 2, x: 0.0, y: 116.13, width: 180.0, height: 130.0, rotation: 0.0, localHoles: [LocalPoint(x: -70.0, y: 18.87), LocalPoint(x: 70.0, y: 18.87), LocalPoint(x: 0.0, y: -71.13)], rects: [LocalRect(x: 0.0, y: 18.87, width: 180.0, height: 34.0), LocalRect(x: 0.0, y: -26.13, width: 34.0, height: 130.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .hinoki, zLayer: 1, x: -92.18, y: 12.39, width: 103.0, height: 150.0, rotation: 0.0, localHoles: [LocalPoint(x: -12.82, y: 32.61), LocalPoint(x: 50.18, y: 32.61), LocalPoint(x: -12.82, y: -77.39)], rects: [LocalRect(x: 18.68, y: 32.61, width: 103.0, height: 34.0), LocalRect(x: -12.82, y: -22.39, width: 34.0, height: 150.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .cedar, zLayer: 0, x: 92.18, y: 12.39, width: 150.0, height: 103.0, rotation: -1.5708, localHoles: [LocalPoint(x: -32.61, y: 12.82), LocalPoint(x: 77.39, y: 12.82), LocalPoint(x: -32.61, y: -50.18)], rects: [LocalRect(x: 22.39, y: 12.82, width: 150.0, height: 34.0), LocalRect(x: -32.61, y: -18.68, width: 34.0, height: 103.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -65.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: -145.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 0, x: 0.0, y: 90.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 34,
            chapter: 4,
            title: "Kyoto Pavilion",
            subtitle: "An intricate pavilion of cypress eaves and frosted bronze.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 24,
            parSeconds: 144,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel35() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -42.0, y: 48.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 42.0, y: 48.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -42.0, y: -8.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 42.0, y: -8.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -110.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 110.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -110.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 110.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -42.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -42.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 42.0, y: 135.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 42.0, y: -85.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -85.0, y: -150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 85.0, y: -150.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -65.0, y: 190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 65.0, y: 190.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -110.0, y: -195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 110.0, y: -195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: -115.0, y: 20.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 115.0, y: 20.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 2),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 3),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: 20.0, width: 134.0, height: 96.0, rotation: 0.0, localHoles: [LocalPoint(x: -42.0, y: 28.0), LocalPoint(x: 42.0, y: 28.0), LocalPoint(x: -42.0, y: -28.0), LocalPoint(x: 42.0, y: -28.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 134.0, height: 96.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: 135.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -42.0, y: 0.0), LocalPoint(x: 42.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 1, x: -110.0, y: 25.0, width: 264.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 1, x: 110.0, y: 25.0, width: 264.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -85.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -42.0, y: 0.0), LocalPoint(x: 42.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p6", shape: .bar, material: .walnut, zLayer: 3, x: -42.0, y: 25.0, width: 264.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -23.0, y: 0.0), LocalPoint(x: 33.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .indigo, zLayer: 3, x: 42.0, y: 25.0, width: 264.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -23.0, y: 0.0), LocalPoint(x: 33.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .matcha, zLayer: 0, x: 0.0, y: -150.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 35,
            chapter: 4,
            title: "Ninefold Knot",
            subtitle: "Eight layered pieces harmonize timber, iron, keys, and ice.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 22,
            parSeconds: 105,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel36() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -110.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 110.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -110.0, y: -45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -20.0, y: -45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 110.0, y: -45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 20.0, y: -45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -110.0, y: -125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: -125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 110.0, y: -125.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -75.0, y: -180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 75.0, y: -180.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -75.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 75.0, y: 195.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -125.0, y: -185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 125.0, y: -185.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: -55.0, y: 0.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 55.0, y: 0.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 2),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 3),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .urushi, zLayer: 2, x: 0.0, y: 128.77, width: 260.0, height: 135.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 16.23), LocalPoint(x: 110.0, y: 16.23), LocalPoint(x: 0.0, y: -78.77)], rects: [LocalRect(x: 0.0, y: 16.23, width: 260.0, height: 34.0), LocalRect(x: 0.0, y: -31.27, width: 34.0, height: 135.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p2", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: 50.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .hinoki, zLayer: 3, x: -87.92, y: -20.8, width: 130.0, height: 135.0, rotation: 0.0, localHoles: [LocalPoint(x: -22.08, y: -24.2), LocalPoint(x: 67.92, y: -24.2), LocalPoint(x: -22.08, y: 70.8)], rects: [LocalRect(x: 22.92, y: -24.2, width: 130.0, height: 34.0), LocalRect(x: -22.08, y: 23.3, width: 34.0, height: 135.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .cedar, zLayer: 3, x: 87.92, y: -20.8, width: 135.0, height: 130.0, rotation: 1.5708, localHoles: [LocalPoint(x: -24.2, y: -22.08), LocalPoint(x: 70.8, y: -22.08), LocalPoint(x: -24.2, y: 67.92)], rects: [LocalRect(x: 23.3, y: -22.08, width: 135.0, height: 34.0), LocalRect(x: -24.2, y: 22.92, width: 34.0, height: 130.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 0, x: 0.0, y: -45.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: -20.0, y: 0.0), LocalPoint(x: 20.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: -125.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .indigo, zLayer: 4, x: 0.0, y: -37.5, width: 219.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -87.5, y: 0.0), LocalPoint(x: 87.5, y: 0.0), LocalPoint(x: 7.5, y: -20.0), LocalPoint(x: 7.5, y: 20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 219.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .matcha, zLayer: 0, x: 0.0, y: -180.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 36,
            chapter: 4,
            title: "Grandmaster Joinery",
            subtitle: "The master artisan's final puzzle: patience unlocks every beam.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 18,
            parSeconds: 85,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel37() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -105.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 105.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -105.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 55.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -105.0, y: -30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 105.0, y: -30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -105.0, y: -115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 105.0, y: -115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -115.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -65.0, y: -175.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 65.0, y: -175.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: -52.0, y: -30.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 52.0, y: -115.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 5),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 3),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 4),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 2),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 3, x: -52.5, y: 140.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 2, x: 52.5, y: 140.0, width: 149.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -52.5, y: 0.0), LocalPoint(x: 52.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 149.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: 55.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .indigo, zLayer: 2, x: 0.0, y: -30.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 3, x: 0.0, y: -115.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 0, x: -105.0, y: 12.5, width: 299.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -127.5, y: 0.0), LocalPoint(x: 127.5, y: 0.0), LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 299.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 4, x: 0.0, y: 12.5, width: 299.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -127.5, y: 0.0), LocalPoint(x: 127.5, y: 0.0), LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 299.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .matcha, zLayer: 0, x: 105.0, y: 12.5, width: 299.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -127.5, y: 0.0), LocalPoint(x: 127.5, y: 0.0), LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 299.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .urushi, zLayer: 1, x: 0.0, y: -175.0, width: 174.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -65.0, y: 0.0), LocalPoint(x: 65.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 174.0, height: 34.0)], keyTargetHoleId: "h16"),
        ]
        return LevelBlueprint(
            number: 37,
            chapter: 5,
            title: "Single Thread",
            subtitle: "Clear the foundation from below — every careless park traps the loom above.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 20,
            parSeconds: 120,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel38() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -48.0, y: 123.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 48.0, y: 123.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -48.0, y: 77.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 48.0, y: 77.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -48.0, y: -27.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 48.0, y: -27.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -48.0, y: -73.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 48.0, y: -73.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -115.0, y: 123.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 115.0, y: 123.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -115.0, y: -73.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 115.0, y: -73.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -48.0, y: -128.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 48.0, y: -128.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -85.0, y: -176.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 85.0, y: -176.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h20", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h21", x: 0.0, y: 100.0, initiallyLocked: false),
            BoardHoleSpec(id: "h22", x: 0.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h23", x: 0.0, y: -176.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 4),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 3),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 2),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 1),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 1),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .hinoki, zLayer: 2, x: 0.0, y: 100.0, width: 146.0, height: 86.0, rotation: 0.0, localHoles: [LocalPoint(x: -48.0, y: 23.0), LocalPoint(x: 48.0, y: 23.0), LocalPoint(x: -48.0, y: -23.0), LocalPoint(x: 48.0, y: -23.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 146.0, height: 86.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: -50.0, width: 146.0, height: 86.0, rotation: 0.0, localHoles: [LocalPoint(x: -48.0, y: 23.0), LocalPoint(x: 48.0, y: 23.0), LocalPoint(x: -48.0, y: -23.0), LocalPoint(x: 48.0, y: -23.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 146.0, height: 86.0)], keyTargetHoleId: "h20"),
            PlankSpec(id: "p3", shape: .bar, material: .urushi, zLayer: 3, x: -81.5, y: 123.0, width: 111.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -33.5, y: 0.0), LocalPoint(x: 33.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 111.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .cedar, zLayer: 3, x: 81.5, y: 123.0, width: 111.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -33.5, y: 0.0), LocalPoint(x: 33.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 111.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 1, x: -115.0, y: 25.0, width: 240.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -98.0, y: 0.0), LocalPoint(x: 98.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 240.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .walnut, zLayer: 1, x: 115.0, y: 25.0, width: 240.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -98.0, y: 0.0), LocalPoint(x: 98.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 240.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .indigo, zLayer: 4, x: -48.0, y: -25.5, width: 249.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -102.5, y: 0.0), LocalPoint(x: 102.5, y: 0.0), LocalPoint(x: 1.5, y: 0.0), LocalPoint(x: 47.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .matcha, zLayer: 4, x: 48.0, y: -25.5, width: 249.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -102.5, y: 0.0), LocalPoint(x: 102.5, y: 0.0), LocalPoint(x: 1.5, y: 0.0), LocalPoint(x: 47.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.0, height: 34.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p9", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -176.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: "h18"),
        ]
        return LevelBlueprint(
            number: 38,
            chapter: 5,
            title: "Buried Vault",
            subtitle: "Hidden sockets sleep beneath wide cedar and forged-iron vaults.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 20,
            parSeconds: 120,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel39() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 110.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 0.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -110.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 110.0, y: 15.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -110.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 110.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -70.0, y: -172.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 70.0, y: -172.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -60.0, y: 78.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 60.0, y: 78.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h16", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: -55.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h19", x: 55.0, y: 15.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 4),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 5),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 2),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 3),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 3, x: -55.0, y: 140.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .matcha, zLayer: 2, x: 55.0, y: 140.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: 77.5, width: 169.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -62.5, y: 0.0), LocalPoint(x: 62.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 169.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .kurogane, zLayer: 0, x: 0.0, y: 15.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 3, x: 0.0, y: -47.5, width: 169.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -62.5, y: 0.0), LocalPoint(x: 62.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 169.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 2, x: -110.0, y: 15.0, width: 294.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -125.0, y: 0.0), LocalPoint(x: 125.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 294.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .cedar, zLayer: 3, x: 110.0, y: 15.0, width: 294.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -125.0, y: 0.0), LocalPoint(x: 125.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 294.0, height: 34.0)], keyTargetHoleId: "h16"),
            PlankSpec(id: "p8", shape: .bar, material: .indigo, zLayer: 4, x: 0.0, y: -110.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p9", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -172.0, width: 184.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -70.0, y: 0.0), LocalPoint(x: 70.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 184.0, height: 34.0)], keyTargetHoleId: "h15"),
            PlankSpec(id: "p10", shape: .bar, material: .hinoki, zLayer: 4, x: 0.0, y: 78.0, width: 164.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -60.0, y: 0.0), LocalPoint(x: 60.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 39,
            chapter: 5,
            title: "Iron Pinwheel",
            subtitle: "Cast-iron spokes bind four layers beneath a frozen upper axle.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 16,
            parSeconds: 96,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel40() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -110.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 110.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 60.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -110.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 110.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -110.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 110.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -75.0, y: -172.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 75.0, y: -172.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: -55.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 55.0, y: -110.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 3),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 4),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 3),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 1),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 1),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .cedar, zLayer: 2, x: -55.0, y: 145.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 3, x: 55.0, y: 145.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .walnut, zLayer: 1, x: 0.0, y: 60.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -25.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .urushi, zLayer: 3, x: 0.0, y: -110.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 0, x: -110.0, y: 17.5, width: 299.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -127.5, y: 0.0), LocalPoint(x: 127.5, y: 0.0), LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 299.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .matcha, zLayer: 0, x: 110.0, y: 17.5, width: 299.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -127.5, y: 0.0), LocalPoint(x: 127.5, y: 0.0), LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 299.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p8", shape: .bar, material: .kurogane, zLayer: 4, x: 0.0, y: 17.5, width: 299.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -127.5, y: 0.0), LocalPoint(x: 127.5, y: 0.0), LocalPoint(x: -42.5, y: 0.0), LocalPoint(x: 42.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 299.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .hinoki, zLayer: 1, x: 0.0, y: -172.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: "h16"),
            PlankSpec(id: "p10", shape: .bar, material: .cedar, zLayer: 5, x: -55.0, y: 102.5, width: 183.01, height: 34.0, rotation: 0.65789, localHoles: [LocalPoint(x: -69.51, y: 0.0), LocalPoint(x: 69.51, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 183.01, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 40,
            chapter: 5,
            title: "Threefold Seal",
            subtitle: "Drop the lower key beams cleanly out the bottom to thaw the upper seals.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 21,
            parSeconds: 126,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel41() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -105.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -105.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 105.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -105.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -105.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 105.0, y: -110.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 105.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: 35.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -75.0, y: -172.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 75.0, y: -172.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -55.0, y: 88.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 55.0, y: 88.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h20", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h21", x: -55.0, y: -25.0, initiallyLocked: false),
            BoardHoleSpec(id: "h22", x: 55.0, y: -110.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 4),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 3),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 1),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 3),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 1),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .lBracket, material: .urushi, zLayer: 3, x: -78.75, y: 113.75, width: 145.0, height: 145.0, rotation: 0.0, localHoles: [LocalPoint(x: -26.25, y: 26.25), LocalPoint(x: 78.75, y: 26.25), LocalPoint(x: -26.25, y: -78.75)], rects: [LocalRect(x: 26.25, y: 26.25, width: 145.0, height: 34.0), LocalRect(x: -26.25, y: -26.25, width: 34.0, height: 145.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .cedar, zLayer: 2, x: 78.75, y: 113.75, width: 145.0, height: 145.0, rotation: -1.5708, localHoles: [LocalPoint(x: -26.25, y: 26.25), LocalPoint(x: 78.75, y: 26.25), LocalPoint(x: -26.25, y: -78.75)], rects: [LocalRect(x: 26.25, y: 26.25, width: 145.0, height: 34.0), LocalRect(x: -26.25, y: -26.25, width: 34.0, height: 145.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .indigo, zLayer: 1, x: -76.81, y: -90.32, width: 145.0, height: 125.0, rotation: 0.0, localHoles: [LocalPoint(x: -28.19, y: -19.68), LocalPoint(x: 76.81, y: -19.68), LocalPoint(x: -28.19, y: 65.32)], rects: [LocalRect(x: 24.31, y: -19.68, width: 145.0, height: 34.0), LocalRect(x: -28.19, y: 22.82, width: 34.0, height: 125.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .matcha, zLayer: 0, x: 76.81, y: -90.32, width: 125.0, height: 145.0, rotation: 1.5708, localHoles: [LocalPoint(x: -19.68, y: -28.19), LocalPoint(x: 65.32, y: -28.19), LocalPoint(x: -19.68, y: 76.81)], rects: [LocalRect(x: 22.82, y: -28.19, width: 125.0, height: 34.0), LocalRect(x: -19.68, y: 24.31, width: 34.0, height: 145.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 4, x: 0.0, y: 35.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 2, x: 0.0, y: -25.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 3, x: 0.0, y: -110.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .walnut, zLayer: 5, x: 0.0, y: 15.0, width: 294.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -125.0, y: 0.0), LocalPoint(x: 125.0, y: 0.0), LocalPoint(x: -20.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 294.0, height: 34.0)], keyTargetHoleId: "h20"),
            PlankSpec(id: "p9", shape: .bar, material: .hinoki, zLayer: 4, x: 0.0, y: -172.0, width: 194.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 194.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 0, x: 0.0, y: 88.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 41,
            chapter: 5,
            title: "Frostbite Cage",
            subtitle: "Shatter the upper frost anchors by stripping the lower brackets first.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 29,
            parSeconds: 174,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel42() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -110.0, y: 70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 110.0, y: 70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 70.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -110.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 110.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -5.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -110.0, y: -80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 110.0, y: -80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -110.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 110.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 0.0, y: -155.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h20", x: -55.0, y: -80.0, initiallyLocked: false),
            BoardHoleSpec(id: "h21", x: 55.0, y: -5.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 5),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 3),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 2),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 1),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 1),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 3, x: 0.0, y: 145.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 2, x: 0.0, y: 70.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .kurogane, zLayer: 3, x: 0.0, y: -5.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p4", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -80.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 3, x: 0.0, y: -155.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 0, x: -110.0, y: -5.0, width: 344.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -150.0, y: 0.0), LocalPoint(x: 150.0, y: 0.0), LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 344.0, height: 34.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p7", shape: .bar, material: .hinoki, zLayer: 0, x: 110.0, y: -5.0, width: 344.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -150.0, y: 0.0), LocalPoint(x: 150.0, y: 0.0), LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 344.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .indigo, zLayer: 1, x: 0.0, y: -5.0, width: 344.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -150.0, y: 0.0), LocalPoint(x: 150.0, y: 0.0), LocalPoint(x: -75.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0), LocalPoint(x: 75.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 344.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .matcha, zLayer: 4, x: -55.0, y: 107.5, width: 177.14, height: 34.0, rotation: -0.59842, localHoles: [LocalPoint(x: -66.57, y: 0.0), LocalPoint(x: 66.57, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 177.14, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .kurogane, zLayer: 4, x: 55.0, y: -117.5, width: 177.14, height: 34.0, rotation: -0.59842, localHoles: [LocalPoint(x: -66.57, y: 0.0), LocalPoint(x: 66.57, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 177.14, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 42,
            chapter: 5,
            title: "Clockwork Torii",
            subtitle: "Twin shrine gates demand bottom-up precision through narrow chutes.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 40,
            parSeconds: 240,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel43() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -54.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 54.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 45.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -105.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 105.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -50.0, y: -90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 50.0, y: -90.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -50.0, y: -134.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 50.0, y: -134.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -105.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 105.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -85.0, y: -182.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 85.0, y: -182.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 0.0, y: -112.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 0.0, y: -182.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 5),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 4),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 2),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 3),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .urushi, zLayer: 3, x: 0.0, y: 120.69, width: 148.0, height: 140.0, rotation: 0.0, localHoles: [LocalPoint(x: -54.0, y: 24.31), LocalPoint(x: 54.0, y: 24.31), LocalPoint(x: 0.0, y: -75.69)], rects: [LocalRect(x: 0.0, y: 24.31, width: 148.0, height: 34.0), LocalRect(x: 0.0, y: -25.69, width: 34.0, height: 140.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 2, x: -52.5, y: 95.0, width: 189.0, height: 34.0, rotation: -0.76101, localHoles: [LocalPoint(x: -72.5, y: 0.0), LocalPoint(x: 72.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 189.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 1, x: 52.5, y: 95.0, width: 189.0, height: 34.0, rotation: -2.38058, localHoles: [LocalPoint(x: -72.5, y: 0.0), LocalPoint(x: 72.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 189.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: -112.0, width: 148.0, height: 80.0, rotation: 0.0, localHoles: [LocalPoint(x: -50.0, y: 22.0), LocalPoint(x: 50.0, y: 22.0), LocalPoint(x: -50.0, y: -22.0), LocalPoint(x: 50.0, y: -22.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 148.0, height: 80.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 4, x: -105.0, y: 47.5, width: 239.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -97.5, y: 0.0), LocalPoint(x: 97.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 239.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 4, x: 105.0, y: 47.5, width: 239.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -97.5, y: 0.0), LocalPoint(x: 97.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 239.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .matcha, zLayer: 3, x: 0.0, y: -50.0, width: 254.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -105.0, y: 0.0), LocalPoint(x: 105.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 254.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .urushi, zLayer: 2, x: 0.0, y: -182.0, width: 214.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -85.0, y: 0.0), LocalPoint(x: 85.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 214.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p9", shape: .bar, material: .hinoki, zLayer: 1, x: -50.0, y: -112.0, width: 88.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -22.0, y: 0.0), LocalPoint(x: 22.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 88.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .cedar, zLayer: 1, x: 50.0, y: -112.0, width: 88.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -22.0, y: 0.0), LocalPoint(x: 22.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 88.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 43,
            chapter: 5,
            title: "Kintsugi Labyrinth",
            subtitle: "Unbind the lower iron slab before the golden diagonals can tumble.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 21,
            parSeconds: 126,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel44() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 0.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 110.0, y: 140.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -110.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 0.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 110.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -110.0, y: -40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 110.0, y: -40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: -40.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -110.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 110.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -80.0, y: -184.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 80.0, y: -184.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: -55.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 55.0, y: -40.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 4),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 3),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 2),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 1),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 1),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .kurogane, zLayer: 2, x: -55.0, y: 140.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .kurogane, zLayer: 3, x: 55.0, y: 140.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .hinoki, zLayer: 3, x: -55.0, y: 50.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .hinoki, zLayer: 2, x: 55.0, y: 50.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 2, x: 0.0, y: -40.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p6", shape: .bar, material: .cedar, zLayer: 3, x: 0.0, y: -130.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .walnut, zLayer: 0, x: -110.0, y: 5.0, width: 314.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -135.0, y: 0.0), LocalPoint(x: 135.0, y: 0.0), LocalPoint(x: -45.0, y: 0.0), LocalPoint(x: 45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 314.0, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p8", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: 5.0, width: 314.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -135.0, y: 0.0), LocalPoint(x: 135.0, y: 0.0), LocalPoint(x: -45.0, y: 0.0), LocalPoint(x: 45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 314.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .indigo, zLayer: 0, x: 110.0, y: 5.0, width: 314.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -135.0, y: 0.0), LocalPoint(x: 135.0, y: 0.0), LocalPoint(x: -45.0, y: 0.0), LocalPoint(x: 45.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 314.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 4, x: -55.0, y: 95.0, width: 186.13, height: 34.0, rotation: -0.68573, localHoles: [LocalPoint(x: -71.06, y: 0.0), LocalPoint(x: 71.06, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 186.13, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: -184.0, width: 204.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: "h16"),
        ]
        return LevelBlueprint(
            number: 44,
            chapter: 5,
            title: "Tetsu Gauntlet",
            subtitle: "Four cast-iron girders guard a dense cypress frame — clear low to high.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 23,
            parSeconds: 138,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel45() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -68.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 68.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -110.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -110.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 110.0, y: 50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 110.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: -50.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -110.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 110.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 0.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 110.0, y: 145.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -80.0, y: -186.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 80.0, y: -186.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -110.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -55.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 55.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 110.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h20", x: -55.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h21", x: 55.0, y: -50.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 4),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 1),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 1),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 2),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 3),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .tBar, material: .kurogane, zLayer: 2, x: 0.0, y: 124.38, width: 176.0, height: 135.0, rotation: 0.0, localHoles: [LocalPoint(x: -68.0, y: 20.62), LocalPoint(x: 68.0, y: 20.62), LocalPoint(x: 0.0, y: -74.38)], rects: [LocalRect(x: 0.0, y: 20.62, width: 176.0, height: 34.0), LocalRect(x: 0.0, y: -26.88, width: 34.0, height: 135.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .urushi, zLayer: 3, x: -81.55, y: 25.86, width: 150.0, height: 140.0, rotation: 0.0, localHoles: [LocalPoint(x: -28.45, y: 24.14), LocalPoint(x: 81.55, y: 24.14), LocalPoint(x: -28.45, y: -75.86)], rects: [LocalRect(x: 26.55, y: 24.14, width: 150.0, height: 34.0), LocalRect(x: -28.45, y: -25.86, width: 34.0, height: 140.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .cedar, zLayer: 4, x: 81.55, y: 25.86, width: 140.0, height: 150.0, rotation: -1.5708, localHoles: [LocalPoint(x: -24.14, y: 28.45), LocalPoint(x: 75.86, y: 28.45), LocalPoint(x: -24.14, y: -81.55)], rects: [LocalRect(x: 25.86, y: 28.45, width: 140.0, height: 34.0), LocalRect(x: -24.14, y: -26.55, width: 34.0, height: 150.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .kurogane, zLayer: 1, x: 0.0, y: -50.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .walnut, zLayer: 2, x: 0.0, y: -132.0, width: 264.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -110.0, y: 0.0), LocalPoint(x: 110.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 264.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p6", shape: .bar, material: .indigo, zLayer: 5, x: 0.0, y: -41.0, width: 226.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -91.0, y: 0.0), LocalPoint(x: 91.0, y: 0.0), LocalPoint(x: 9.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 226.0, height: 34.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p7", shape: .bar, material: .hinoki, zLayer: 0, x: -110.0, y: 6.5, width: 321.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -138.5, y: 0.0), LocalPoint(x: 138.5, y: 0.0), LocalPoint(x: -43.5, y: 0.0), LocalPoint(x: 56.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 321.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .matcha, zLayer: 0, x: 110.0, y: 6.5, width: 321.0, height: 34.0, rotation: -1.5708, localHoles: [LocalPoint(x: -138.5, y: 0.0), LocalPoint(x: 138.5, y: 0.0), LocalPoint(x: -43.5, y: 0.0), LocalPoint(x: 56.5, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 321.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .walnut, zLayer: 1, x: -55.0, y: 97.5, width: 189.34, height: 34.0, rotation: -0.71236, localHoles: [LocalPoint(x: -72.67, y: 0.0), LocalPoint(x: 72.67, y: 0.0), LocalPoint(x: -40.89, y: 27.45)], rects: [LocalRect(x: 0.0, y: 0.0, width: 189.34, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 6, x: 55.0, y: 97.5, width: 189.34, height: 34.0, rotation: -2.42924, localHoles: [LocalPoint(x: -72.67, y: 0.0), LocalPoint(x: 72.67, y: 0.0), LocalPoint(x: -40.89, y: -27.45)], rects: [LocalRect(x: 0.0, y: 0.0, width: 189.34, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .kurogane, zLayer: 0, x: 0.0, y: -186.0, width: 204.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -80.0, y: 0.0), LocalPoint(x: 80.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 204.0, height: 34.0)], keyTargetHoleId: "h17"),
        ]
        return LevelBlueprint(
            number: 45,
            chapter: 5,
            title: "Crucible Finale",
            subtitle: "Eleven layered pieces demand bottom-up mastery from move one.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 21,
            parSeconds: 126,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel46() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -40.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 40.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -114.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 114.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -114.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -76.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 114.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 76.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 0.0, y: -24.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 3),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 2),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 1),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 4),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: -24.0, width: 102.0, height: 74.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 20.0), LocalPoint(x: 34.0, y: 20.0), LocalPoint(x: -34.0, y: -20.0), LocalPoint(x: 34.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 102.0, height: 74.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .tBar, material: .urushi, zLayer: 1, x: 0.0, y: 125.98, width: 120.0, height: 126.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 22.02), LocalPoint(x: 40.0, y: 22.02), LocalPoint(x: 0.0, y: -63.98)], rects: [LocalRect(x: 0.0, y: 22.02, width: 120.0, height: 34.0), LocalRect(x: 0.0, y: -20.98, width: 34.0, height: 126.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .hinoki, zLayer: 2, x: -96.42, y: 125.43, width: 114.0, height: 126.0, rotation: 0.0, localHoles: [LocalPoint(x: -17.58, y: 22.58), LocalPoint(x: 56.43, y: 22.58), LocalPoint(x: -17.58, y: -63.42)], rects: [LocalRect(x: 19.43, y: 22.58, width: 114.0, height: 34.0), LocalRect(x: -17.57, y: -20.42, width: 34.0, height: 126.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p4", shape: .lBracket, material: .cedar, zLayer: 3, x: 96.43, y: 125.43, width: 126.0, height: 114.0, rotation: -1.5708, localHoles: [LocalPoint(x: -22.58, y: 17.58), LocalPoint(x: 63.43, y: 17.58), LocalPoint(x: -22.58, y: -56.42)], rects: [LocalRect(x: 20.43, y: 17.58, width: 126.0, height: 34.0), LocalRect(x: -22.57, y: -19.42, width: 34.0, height: 114.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .lBracket, material: .indigo, zLayer: 4, x: -106.81, y: -104.66, width: 78.0, height: 128.0, rotation: 0.0, localHoles: [LocalPoint(x: -7.19, y: -27.34), LocalPoint(x: 30.81, y: -27.34), LocalPoint(x: -7.19, y: 60.66)], rects: [LocalRect(x: 11.81, y: -27.34, width: 78.0, height: 34.0), LocalRect(x: -7.19, y: 16.66, width: 34.0, height: 128.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .lBracket, material: .matcha, zLayer: 5, x: 106.81, y: -104.66, width: 128.0, height: 78.0, rotation: 1.5708, localHoles: [LocalPoint(x: -27.34, y: -7.19), LocalPoint(x: 60.66, y: -7.19), LocalPoint(x: -27.34, y: 30.81)], rects: [LocalRect(x: 16.66, y: -7.19, width: 128.0, height: 34.0), LocalRect(x: -27.34, y: 11.81, width: 34.0, height: 78.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 6, x: -77.0, y: 52.0, width: 249.77, height: 34.0, rotation: -1.93867, localHoles: [LocalPoint(x: -102.88, y: 0.0), LocalPoint(x: 102.88, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.77, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p8", shape: .bar, material: .walnut, zLayer: 7, x: 77.0, y: 52.0, width: 249.77, height: 34.0, rotation: -1.20292, localHoles: [LocalPoint(x: -102.88, y: 0.0), LocalPoint(x: 102.88, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.77, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .kurogane, zLayer: 8, x: -57.0, y: 62.0, width: 158.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.0, y: 0.0), LocalPoint(x: 57.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 158.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 9, x: 57.0, y: 62.0, width: 158.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.0, y: 0.0), LocalPoint(x: 57.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 158.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .hinoki, zLayer: 10, x: -74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 46,
            chapter: 6,
            title: "Eye of the Needle",
            subtitle: "One open socket on turn one — thread the iron vault and upper locks without jamming the chute.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 43,
            parSeconds: 258,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel47() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -34.0, y: 84.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 34.0, y: 84.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -34.0, y: 44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 34.0, y: 44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: -34.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -114.0, y: 44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 114.0, y: 44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 34.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -114.0, y: -136.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -74.0, y: -136.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -114.0, y: -46.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 114.0, y: -136.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 114.0, y: -46.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 74.0, y: -136.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 0.0, y: 64.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 2),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 4),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 3),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 1),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: 64.0, width: 98.0, height: 72.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 20.0), LocalPoint(x: 34.0, y: 20.0), LocalPoint(x: -34.0, y: -20.0), LocalPoint(x: 34.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 98.0, height: 72.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .urushi, zLayer: 1, x: -95.82, y: 119.64, width: 120.0, height: 144.0, rotation: 0.0, localHoles: [LocalPoint(x: -18.18, y: 28.36), LocalPoint(x: 61.82, y: 28.36), LocalPoint(x: -18.18, y: -75.64)], rects: [LocalRect(x: 21.82, y: 28.36, width: 120.0, height: 34.0), LocalRect(x: -18.18, y: -23.64, width: 34.0, height: 144.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .cedar, zLayer: 2, x: 95.82, y: 119.64, width: 144.0, height: 120.0, rotation: -1.5708, localHoles: [LocalPoint(x: -28.36, y: 18.18), LocalPoint(x: 75.64, y: 18.18), LocalPoint(x: -28.36, y: -61.82)], rects: [LocalRect(x: 23.64, y: 18.18, width: 144.0, height: 34.0), LocalRect(x: -28.36, y: -21.82, width: 34.0, height: 120.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .kurogane, zLayer: 3, x: -106.38, y: -108.14, width: 80.0, height: 130.0, rotation: 0.0, localHoles: [LocalPoint(x: -7.62, y: -27.86), LocalPoint(x: 32.38, y: -27.86), LocalPoint(x: -7.62, y: 62.14)], rects: [LocalRect(x: 12.38, y: -27.86, width: 80.0, height: 34.0), LocalRect(x: -7.62, y: 17.14, width: 34.0, height: 130.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .lBracket, material: .walnut, zLayer: 4, x: 106.38, y: -108.14, width: 130.0, height: 80.0, rotation: 1.5708, localHoles: [LocalPoint(x: -27.86, y: -7.62), LocalPoint(x: 62.14, y: -7.62), LocalPoint(x: -27.86, y: 32.38)], rects: [LocalRect(x: 17.14, y: -7.62, width: 130.0, height: 34.0), LocalRect(x: -27.86, y: 12.38, width: 34.0, height: 80.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 5, x: -74.0, y: 44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .matcha, zLayer: 6, x: 74.0, y: 44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .kurogane, zLayer: 7, x: 0.0, y: 148.0, width: 112.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 0.0), LocalPoint(x: 34.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 112.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .indigo, zLayer: 8, x: -74.0, y: -1.0, width: 164.42, height: 34.0, rotation: -2.29744, localHoles: [LocalPoint(x: -60.21, y: 0.0), LocalPoint(x: 60.21, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.42, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 9, x: 74.0, y: -1.0, width: 164.42, height: 34.0, rotation: -0.84415, localHoles: [LocalPoint(x: -60.21, y: 0.0), LocalPoint(x: 60.21, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 164.42, height: 34.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p11", shape: .bar, material: .walnut, zLayer: 10, x: -94.0, y: -46.0, width: 228.39, height: 34.0, rotation: -1.35213, localHoles: [LocalPoint(x: -92.2, y: 0.0), LocalPoint(x: 92.2, y: 0.0), LocalPoint(x: -4.34, y: -19.52)], rects: [LocalRect(x: 0.0, y: 0.0, width: 228.39, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p12", shape: .bar, material: .kurogane, zLayer: 11, x: 94.0, y: -46.0, width: 228.39, height: 34.0, rotation: -1.78947, localHoles: [LocalPoint(x: -92.2, y: 0.0), LocalPoint(x: 92.2, y: 0.0), LocalPoint(x: -4.34, y: 19.52)], rects: [LocalRect(x: 0.0, y: 0.0, width: 228.39, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 47,
            chapter: 6,
            title: "Shogun's Vault",
            subtitle: "An upper iron vault seals the hidden socket — dismantle the diagonal fortress from the right wing first.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 30,
            parSeconds: 180,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel48() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -112.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 0.0, y: 56.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 112.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -112.0, y: 56.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: 0.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 112.0, y: 56.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -114.0, y: -138.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -74.0, y: -138.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 114.0, y: -138.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 74.0, y: -138.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: -95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h17", x: 0.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: 95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 0.0, y: -24.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 2),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 3),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 4),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .indigo, zLayer: 0, x: 0.0, y: -24.0, width: 102.0, height: 74.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 20.0), LocalPoint(x: 34.0, y: 20.0), LocalPoint(x: -34.0, y: -20.0), LocalPoint(x: 34.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 102.0, height: 74.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .hinoki, zLayer: 1, x: -56.0, y: 102.0, width: 188.94, height: 34.0, rotation: -0.68767, localHoles: [LocalPoint(x: -72.47, y: 0.0), LocalPoint(x: 72.47, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.94, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 2, x: 56.0, y: 102.0, width: 188.94, height: 34.0, rotation: -2.45392, localHoles: [LocalPoint(x: -72.47, y: 0.0), LocalPoint(x: 72.47, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.94, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .bar, material: .kurogane, zLayer: 3, x: -56.0, y: 102.0, width: 188.94, height: 34.0, rotation: 0.68767, localHoles: [LocalPoint(x: -72.47, y: 0.0), LocalPoint(x: 72.47, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.94, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .urushi, zLayer: 4, x: 56.0, y: 102.0, width: 188.94, height: 34.0, rotation: 2.45392, localHoles: [LocalPoint(x: -72.47, y: 0.0), LocalPoint(x: 72.47, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.94, height: 34.0)], keyTargetHoleId: "h16"),
            PlankSpec(id: "p6", shape: .bar, material: .walnut, zLayer: 5, x: 0.0, y: 148.0, width: 268.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -112.0, y: 0.0), LocalPoint(x: 112.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 268.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p7", shape: .lBracket, material: .indigo, zLayer: 6, x: -106.52, y: -108.57, width: 80.0, height: 134.0, rotation: 0.0, localHoles: [LocalPoint(x: -7.48, y: -29.43), LocalPoint(x: 32.52, y: -29.43), LocalPoint(x: -7.48, y: 64.57)], rects: [LocalRect(x: 12.52, y: -29.43, width: 80.0, height: 34.0), LocalRect(x: -7.48, y: 17.57, width: 34.0, height: 134.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .lBracket, material: .matcha, zLayer: 7, x: 106.52, y: -108.57, width: 134.0, height: 80.0, rotation: 1.5708, localHoles: [LocalPoint(x: -29.43, y: -7.48), LocalPoint(x: 64.57, y: -7.48), LocalPoint(x: -29.43, y: 32.52)], rects: [LocalRect(x: 17.57, y: -7.48, width: 134.0, height: 34.0), LocalRect(x: -29.43, y: 12.52, width: 34.0, height: 80.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .kurogane, zLayer: 8, x: -74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 9, x: 74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .walnut, zLayer: 10, x: -73.0, y: 6.0, width: 170.82, height: 34.0, rotation: -0.90837, localHoles: [LocalPoint(x: -63.41, y: 0.0), LocalPoint(x: 63.41, y: 0.0), LocalPoint(x: 31.87, y: 24.6)], rects: [LocalRect(x: 0.0, y: 0.0, width: 170.82, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p12", shape: .bar, material: .hinoki, zLayer: 11, x: 73.0, y: 6.0, width: 170.82, height: 34.0, rotation: -2.23322, localHoles: [LocalPoint(x: -63.41, y: 0.0), LocalPoint(x: 63.41, y: 0.0), LocalPoint(x: 31.87, y: -24.6)], rects: [LocalRect(x: 0.0, y: 0.0, width: 170.82, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 48,
            chapter: 6,
            title: "Permafrost Loom",
            subtitle: "A woven crisscross loom locks the permafrost core — unravel the upper weave without jamming the lower gates.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 31,
            parSeconds: 186,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel49() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -112.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: -42.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -112.0, y: 42.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 112.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 112.0, y: 42.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 42.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -112.0, y: -118.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -42.0, y: -118.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -112.0, y: -28.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 112.0, y: -118.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 112.0, y: -28.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 42.0, y: -118.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 0.0, y: 42.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 0.0, y: -28.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -70.0, y: -168.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 70.0, y: -168.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: -168.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 35.0, y: -168.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 5),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 4),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 3),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .lBracket, material: .urushi, zLayer: 0, x: -96.72, y: 115.26, width: 110.0, height: 142.0, rotation: 0.0, localHoles: [LocalPoint(x: -15.28, y: 28.74), LocalPoint(x: 54.72, y: 28.74), LocalPoint(x: -15.28, y: -73.26)], rects: [LocalRect(x: 19.72, y: 28.74, width: 110.0, height: 34.0), LocalRect(x: -15.28, y: -22.26, width: 34.0, height: 142.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .cedar, zLayer: 1, x: 96.72, y: 115.26, width: 142.0, height: 110.0, rotation: -1.5708, localHoles: [LocalPoint(x: -28.74, y: 15.28), LocalPoint(x: 73.26, y: 15.28), LocalPoint(x: -28.74, y: -54.72)], rects: [LocalRect(x: 22.26, y: 15.28, width: 142.0, height: 34.0), LocalRect(x: -28.74, y: -19.72, width: 34.0, height: 110.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .indigo, zLayer: 2, x: -95.96, y: -93.62, width: 110.0, height: 130.0, rotation: 0.0, localHoles: [LocalPoint(x: -16.04, y: -24.37), LocalPoint(x: 53.96, y: -24.37), LocalPoint(x: -16.04, y: 65.63)], rects: [LocalRect(x: 18.96, y: -24.37, width: 110.0, height: 34.0), LocalRect(x: -16.04, y: 20.63, width: 34.0, height: 130.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .matcha, zLayer: 3, x: 95.96, y: -93.62, width: 130.0, height: 110.0, rotation: 1.5708, localHoles: [LocalPoint(x: -24.37, y: -16.04), LocalPoint(x: 65.63, y: -16.04), LocalPoint(x: -24.38, y: 53.96)], rects: [LocalRect(x: 20.63, y: -16.04, width: 130.0, height: 34.0), LocalRect(x: -24.37, y: 18.96, width: 34.0, height: 110.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p5", shape: .tBar, material: .kurogane, zLayer: 4, x: 0.0, y: 116.77, width: 124.0, height: 142.0, rotation: 0.0, localHoles: [LocalPoint(x: -42.0, y: 27.23), LocalPoint(x: 42.0, y: 27.23), LocalPoint(x: 0.0, y: -74.77)], rects: [LocalRect(x: 0.0, y: 27.23, width: 124.0, height: 34.0), LocalRect(x: 0.0, y: -23.77, width: 34.0, height: 142.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 5, x: -56.0, y: 42.0, width: 156.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -56.0, y: 0.0), LocalPoint(x: 56.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 156.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .walnut, zLayer: 6, x: 56.0, y: 42.0, width: 156.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -56.0, y: 0.0), LocalPoint(x: 56.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 156.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .kurogane, zLayer: 7, x: -56.0, y: -28.0, width: 156.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -56.0, y: 0.0), LocalPoint(x: 56.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 156.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .urushi, zLayer: 8, x: 56.0, y: -28.0, width: 156.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -56.0, y: 0.0), LocalPoint(x: 56.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 156.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .kurogane, zLayer: 9, x: 0.0, y: -168.0, width: 184.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -70.0, y: 0.0), LocalPoint(x: 70.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 184.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .walnut, zLayer: 10, x: -56.0, y: -143.0, width: 101.31, height: 34.0, rotation: -2.08128, localHoles: [LocalPoint(x: -28.65, y: 0.0), LocalPoint(x: 28.65, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 101.31, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p12", shape: .bar, material: .hinoki, zLayer: 11, x: 56.0, y: -143.0, width: 101.31, height: 34.0, rotation: -1.06031, localHoles: [LocalPoint(x: -28.65, y: 0.0), LocalPoint(x: 28.65, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 101.31, height: 34.0)], keyTargetHoleId: "h18"),
        ]
        return LevelBlueprint(
            number: 49,
            chapter: 6,
            title: "Twelvefold Knot",
            subtitle: "Four corner brackets, a central iron T-bar, and diagonal knot beams punish every greedy move.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 40,
            parSeconds: 240,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel50() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -110.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: -40.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -110.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 110.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: 110.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 40.0, y: 144.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: -110.0, y: -116.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -40.0, y: -116.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -110.0, y: -28.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 110.0, y: -116.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 110.0, y: -28.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 40.0, y: -116.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 0.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: 0.0, y: -28.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -68.0, y: -168.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 68.0, y: -168.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: -168.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: -34.0, y: -168.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 0),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 5),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 2),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 4),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 3),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .lBracket, material: .urushi, zLayer: 0, x: -94.96, y: 113.77, width: 110.0, height: 146.0, rotation: 0.0, localHoles: [LocalPoint(x: -15.04, y: 30.23), LocalPoint(x: 54.96, y: 30.23), LocalPoint(x: -15.04, y: -75.77)], rects: [LocalRect(x: 19.96, y: 30.23, width: 110.0, height: 34.0), LocalRect(x: -15.04, y: -22.77, width: 34.0, height: 146.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .lBracket, material: .cedar, zLayer: 1, x: 94.96, y: 113.77, width: 146.0, height: 110.0, rotation: -1.5708, localHoles: [LocalPoint(x: -30.23, y: 15.04), LocalPoint(x: 75.77, y: 15.04), LocalPoint(x: -30.23, y: -54.96)], rects: [LocalRect(x: 22.77, y: 15.04, width: 146.0, height: 34.0), LocalRect(x: -30.23, y: -19.96, width: 34.0, height: 110.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .indigo, zLayer: 2, x: -93.82, y: -92.34, width: 110.0, height: 128.0, rotation: 0.0, localHoles: [LocalPoint(x: -16.18, y: -23.66), LocalPoint(x: 53.82, y: -23.66), LocalPoint(x: -16.18, y: 64.34)], rects: [LocalRect(x: 18.82, y: -23.66, width: 110.0, height: 34.0), LocalRect(x: -16.18, y: 20.34, width: 34.0, height: 128.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .matcha, zLayer: 3, x: 93.82, y: -92.34, width: 128.0, height: 110.0, rotation: 1.5708, localHoles: [LocalPoint(x: -23.66, y: -16.18), LocalPoint(x: 64.34, y: -16.18), LocalPoint(x: -23.66, y: 53.82)], rects: [LocalRect(x: 20.34, y: -16.18, width: 128.0, height: 34.0), LocalRect(x: -23.66, y: 18.82, width: 34.0, height: 110.0)], keyTargetHoleId: "h17"),
            PlankSpec(id: "p5", shape: .bar, material: .hinoki, zLayer: 4, x: -55.0, y: 38.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .kurogane, zLayer: 5, x: 55.0, y: 38.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 6, x: -55.0, y: -28.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .urushi, zLayer: 7, x: 55.0, y: -28.0, width: 154.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -55.0, y: 0.0), LocalPoint(x: 55.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 154.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .kurogane, zLayer: 8, x: 0.0, y: -168.0, width: 180.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -68.0, y: 0.0), LocalPoint(x: 68.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 180.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .walnut, zLayer: 9, x: -20.0, y: 91.0, width: 157.3, height: 34.0, rotation: -1.20996, localHoles: [LocalPoint(x: -56.65, y: 0.0), LocalPoint(x: 56.65, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 157.3, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .hinoki, zLayer: 10, x: 20.0, y: 91.0, width: 157.3, height: 34.0, rotation: -1.93163, localHoles: [LocalPoint(x: -56.65, y: 0.0), LocalPoint(x: 56.65, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 157.3, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p12", shape: .bar, material: .kurogane, zLayer: 11, x: -54.0, y: -142.0, width: 103.06, height: 34.0, rotation: -2.06474, localHoles: [LocalPoint(x: -29.53, y: 0.0), LocalPoint(x: 29.53, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 103.06, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 50,
            chapter: 6,
            title: "Mirror Trap",
            subtitle: "Perfect symmetry hides a deadly trap — pull the wrong wing and deadlock six moves later.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 40,
            parSeconds: 240,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel51() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -34.0, y: 78.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 34.0, y: 78.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -34.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 34.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -40.0, y: -34.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 40.0, y: -34.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -116.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -76.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: -116.0, y: -34.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 116.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 116.0, y: -34.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 76.0, y: -130.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -116.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: -34.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 116.0, y: 38.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 34.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h20", x: 0.0, y: 58.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 3),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 4),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 2),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 1),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 5),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: 58.0, width: 102.0, height: 74.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 20.0), LocalPoint(x: 34.0, y: 20.0), LocalPoint(x: -34.0, y: -20.0), LocalPoint(x: 34.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 102.0, height: 74.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .tBar, material: .kurogane, zLayer: 1, x: 0.0, y: -59.5, width: 120.0, height: 136.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 25.5), LocalPoint(x: 40.0, y: 25.5), LocalPoint(x: 0.0, y: -70.5)], rects: [LocalRect(x: 0.0, y: 25.5, width: 120.0, height: 34.0), LocalRect(x: 0.0, y: -22.5, width: 34.0, height: 136.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .kurogane, zLayer: 2, x: -108.59, y: -99.78, width: 80.0, height: 136.0, rotation: 0.0, localHoles: [LocalPoint(x: -7.41, y: -30.22), LocalPoint(x: 32.59, y: -30.22), LocalPoint(x: -7.41, y: 65.78)], rects: [LocalRect(x: 12.59, y: -30.22, width: 80.0, height: 34.0), LocalRect(x: -7.41, y: 17.78, width: 34.0, height: 136.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .walnut, zLayer: 3, x: 108.59, y: -99.78, width: 136.0, height: 80.0, rotation: 1.5708, localHoles: [LocalPoint(x: -30.22, y: -7.41), LocalPoint(x: 65.78, y: -7.41), LocalPoint(x: -30.22, y: 32.59)], rects: [LocalRect(x: 17.78, y: -7.41, width: 136.0, height: 34.0), LocalRect(x: -30.22, y: 12.59, width: 34.0, height: 80.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .urushi, zLayer: 4, x: -75.0, y: 93.0, width: 181.2, height: 34.0, rotation: 0.93021, localHoles: [LocalPoint(x: -68.6, y: 0.0), LocalPoint(x: 68.6, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 181.2, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .cedar, zLayer: 5, x: 75.0, y: 93.0, width: 181.2, height: 34.0, rotation: 2.21138, localHoles: [LocalPoint(x: -68.6, y: 0.0), LocalPoint(x: 68.6, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 181.2, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 6, x: 0.0, y: 148.0, width: 112.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 0.0), LocalPoint(x: 34.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 112.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .hinoki, zLayer: 7, x: -75.0, y: 38.0, width: 126.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -41.0, y: 0.0), LocalPoint(x: 41.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 126.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .matcha, zLayer: 8, x: 75.0, y: 38.0, width: 126.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -41.0, y: 0.0), LocalPoint(x: 41.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 126.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .indigo, zLayer: 9, x: -75.0, y: 22.0, width: 182.81, height: 34.0, rotation: -2.20277, localHoles: [LocalPoint(x: -69.4, y: 0.0), LocalPoint(x: 69.4, y: 0.0), LocalPoint(x: -37.13, y: 23.63)], rects: [LocalRect(x: 0.0, y: 0.0, width: 182.81, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .kurogane, zLayer: 10, x: 75.0, y: 22.0, width: 182.81, height: 34.0, rotation: -0.93882, localHoles: [LocalPoint(x: -69.4, y: 0.0), LocalPoint(x: 69.4, y: 0.0), LocalPoint(x: -37.13, y: -23.63)], rects: [LocalRect(x: 0.0, y: 0.0, width: 182.81, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p12", shape: .bar, material: .urushi, zLayer: 11, x: -78.0, y: -34.0, width: 120.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -38.0, y: 0.0), LocalPoint(x: 38.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 120.0, height: 34.0)], keyTargetHoleId: "h17"),
        ]
        return LevelBlueprint(
            number: 51,
            chapter: 6,
            title: "Blacksmith's Nightmare",
            subtitle: "Heavy Kurogane anvil and iron T-hammer lock the forge — thread one opening through solid iron.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 45,
            parSeconds: 270,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel52() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -72.0, y: 152.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 72.0, y: 152.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: 0.0, y: 152.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: -112.0, y: 86.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -44.0, y: 86.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 44.0, y: 86.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 112.0, y: 86.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: 0.0, y: 16.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -72.0, y: 16.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 72.0, y: 16.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: -112.0, y: -54.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: 0.0, y: -54.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: 112.0, y: -54.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -72.0, y: -126.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 72.0, y: -126.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: -112.0, y: -176.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 0.0, y: -176.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: 112.0, y: -176.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: -95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h19", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h20", x: 95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h21", x: -36.0, y: 152.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 5),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 4),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 3),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 6),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 0),
            BoltSpec(id: "b17", holeId: "h17", frostCount: 2),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .bar, material: .urushi, zLayer: 0, x: 0.0, y: 152.0, width: 188.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -72.0, y: 0.0), LocalPoint(x: 72.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .bar, material: .cedar, zLayer: 1, x: -78.0, y: 86.0, width: 112.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 0.0), LocalPoint(x: 34.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 112.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .bar, material: .cedar, zLayer: 2, x: 78.0, y: 86.0, width: 112.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 0.0), LocalPoint(x: 34.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 112.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .tBar, material: .kurogane, zLayer: 3, x: 0.0, y: 69.82, width: 128.0, height: 110.0, rotation: 0.0, localHoles: [LocalPoint(x: -44.0, y: 16.18), LocalPoint(x: 44.0, y: 16.18), LocalPoint(x: 0.0, y: -53.82)], rects: [LocalRect(x: 0.0, y: 16.18, width: 128.0, height: 34.0), LocalRect(x: 0.0, y: -18.82, width: 34.0, height: 110.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .bar, material: .kurogane, zLayer: 4, x: 0.0, y: 16.0, width: 188.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -72.0, y: 0.0), LocalPoint(x: 72.0, y: 0.0), LocalPoint(x: 0.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .bar, material: .hinoki, zLayer: 5, x: -56.0, y: -54.0, width: 156.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -56.0, y: 0.0), LocalPoint(x: 56.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 156.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .matcha, zLayer: 6, x: 56.0, y: -54.0, width: 156.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -56.0, y: 0.0), LocalPoint(x: 56.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 156.0, height: 34.0)], keyTargetHoleId: "h20"),
            PlankSpec(id: "p8", shape: .bar, material: .kurogane, zLayer: 7, x: 0.0, y: -126.0, width: 188.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -72.0, y: 0.0), LocalPoint(x: 72.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 188.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .lBracket, material: .walnut, zLayer: 8, x: -84.89, y: -144.53, width: 152.0, height: 162.0, rotation: 0.0, localHoles: [LocalPoint(x: -27.11, y: -31.47), LocalPoint(x: 84.89, y: -31.47), LocalPoint(x: -27.11, y: 90.53)], rects: [LocalRect(x: 28.89, y: -31.47, width: 152.0, height: 34.0), LocalRect(x: -27.11, y: 29.53, width: 34.0, height: 162.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p10", shape: .lBracket, material: .urushi, zLayer: 9, x: 84.89, y: -144.53, width: 162.0, height: 152.0, rotation: 1.5708, localHoles: [LocalPoint(x: -31.47, y: -27.11), LocalPoint(x: 90.53, y: -27.11), LocalPoint(x: -31.47, y: 84.89)], rects: [LocalRect(x: 29.53, y: -27.11, width: 162.0, height: 34.0), LocalRect(x: -31.47, y: 28.89, width: 34.0, height: 152.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .indigo, zLayer: 10, x: -92.0, y: 119.0, width: 121.18, height: 34.0, rotation: -2.11566, localHoles: [LocalPoint(x: -38.59, y: 0.0), LocalPoint(x: 38.59, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 121.18, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p12", shape: .bar, material: .kurogane, zLayer: 11, x: 92.0, y: 119.0, width: 121.18, height: 34.0, rotation: -1.02593, localHoles: [LocalPoint(x: -38.59, y: 0.0), LocalPoint(x: 38.59, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 121.18, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 52,
            chapter: 6,
            title: "Shattered Pagoda",
            subtitle: "Five staggered pagoda eaves with one open socket — pendulum-reclaim every high-degree tier.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 30,
            parSeconds: 180,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel53() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -40.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 40.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -114.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 114.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -114.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -76.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 114.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 76.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 95.0, y: 202.0, initiallyLocked: true),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 4),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 6),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 5),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 0),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 0),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 2),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 0),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 0),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 3),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: -24.0, width: 102.0, height: 74.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 20.0), LocalPoint(x: 34.0, y: 20.0), LocalPoint(x: -34.0, y: -20.0), LocalPoint(x: 34.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 102.0, height: 74.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .tBar, material: .urushi, zLayer: 1, x: 0.0, y: 125.98, width: 120.0, height: 126.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 22.02), LocalPoint(x: 40.0, y: 22.02), LocalPoint(x: 0.0, y: -63.98)], rects: [LocalRect(x: 0.0, y: 22.02, width: 120.0, height: 34.0), LocalRect(x: 0.0, y: -20.98, width: 34.0, height: 126.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .hinoki, zLayer: 2, x: -96.42, y: 125.43, width: 114.0, height: 126.0, rotation: 0.0, localHoles: [LocalPoint(x: -17.58, y: 22.58), LocalPoint(x: 56.43, y: 22.58), LocalPoint(x: -17.58, y: -63.42)], rects: [LocalRect(x: 19.43, y: 22.58, width: 114.0, height: 34.0), LocalRect(x: -17.57, y: -20.42, width: 34.0, height: 126.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .cedar, zLayer: 3, x: 96.43, y: 125.43, width: 126.0, height: 114.0, rotation: -1.5708, localHoles: [LocalPoint(x: -22.58, y: 17.58), LocalPoint(x: 63.43, y: 17.58), LocalPoint(x: -22.58, y: -56.42)], rects: [LocalRect(x: 20.43, y: 17.58, width: 126.0, height: 34.0), LocalRect(x: -22.57, y: -19.42, width: 34.0, height: 114.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .lBracket, material: .indigo, zLayer: 4, x: -106.81, y: -104.66, width: 78.0, height: 128.0, rotation: 0.0, localHoles: [LocalPoint(x: -7.19, y: -27.34), LocalPoint(x: 30.81, y: -27.34), LocalPoint(x: -7.19, y: 60.66)], rects: [LocalRect(x: 11.81, y: -27.34, width: 78.0, height: 34.0), LocalRect(x: -7.19, y: 16.66, width: 34.0, height: 128.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p6", shape: .lBracket, material: .matcha, zLayer: 5, x: 106.81, y: -104.66, width: 128.0, height: 78.0, rotation: 1.5708, localHoles: [LocalPoint(x: -27.34, y: -7.19), LocalPoint(x: 60.66, y: -7.19), LocalPoint(x: -27.34, y: 30.81)], rects: [LocalRect(x: 16.66, y: -7.19, width: 128.0, height: 34.0), LocalRect(x: -27.34, y: 11.81, width: 34.0, height: 78.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 6, x: -77.0, y: 52.0, width: 249.77, height: 34.0, rotation: -1.93867, localHoles: [LocalPoint(x: -102.88, y: 0.0), LocalPoint(x: 102.88, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.77, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .walnut, zLayer: 7, x: 77.0, y: 52.0, width: 249.77, height: 34.0, rotation: -1.20292, localHoles: [LocalPoint(x: -102.88, y: 0.0), LocalPoint(x: 102.88, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.77, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .kurogane, zLayer: 8, x: -57.0, y: 62.0, width: 158.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.0, y: 0.0), LocalPoint(x: 57.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 158.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .hinoki, zLayer: 9, x: -74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .urushi, zLayer: 10, x: 74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: "h18"),
        ]
        return LevelBlueprint(
            number: 53,
            chapter: 6,
            title: "Zero Margin",
            subtitle: "Only THREE spare holes exist on the entire 17-bolt board — zero buried sockets, zero margin for error.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 38,
            parSeconds: 228,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    private static func makeLevel54() -> LevelBlueprint {
        let holes: [BoardHoleSpec] = [
            BoardHoleSpec(id: "h0", x: -34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h1", x: 34.0, y: -4.0, initiallyLocked: false),
            BoardHoleSpec(id: "h2", x: -34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h3", x: 34.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h4", x: -40.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h5", x: 40.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h6", x: 0.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h7", x: -114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h8", x: -114.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h9", x: 114.0, y: 148.0, initiallyLocked: false),
            BoardHoleSpec(id: "h10", x: 114.0, y: 62.0, initiallyLocked: false),
            BoardHoleSpec(id: "h11", x: -114.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h12", x: -76.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h13", x: -114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h14", x: 114.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h15", x: 114.0, y: -44.0, initiallyLocked: false),
            BoardHoleSpec(id: "h16", x: 76.0, y: -132.0, initiallyLocked: false),
            BoardHoleSpec(id: "h17", x: -95.0, y: 202.0, initiallyLocked: false),
            BoardHoleSpec(id: "h18", x: 0.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h19", x: 95.0, y: 202.0, initiallyLocked: true),
            BoardHoleSpec(id: "h20", x: 0.0, y: -24.0, initiallyLocked: false),
        ]
        let bolts: [BoltSpec] = [
            BoltSpec(id: "b0", holeId: "h0", frostCount: 2),
            BoltSpec(id: "b1", holeId: "h1", frostCount: 0),
            BoltSpec(id: "b2", holeId: "h2", frostCount: 0),
            BoltSpec(id: "b3", holeId: "h3", frostCount: 0),
            BoltSpec(id: "b4", holeId: "h4", frostCount: 0),
            BoltSpec(id: "b5", holeId: "h5", frostCount: 5),
            BoltSpec(id: "b6", holeId: "h6", frostCount: 0),
            BoltSpec(id: "b7", holeId: "h7", frostCount: 0),
            BoltSpec(id: "b8", holeId: "h8", frostCount: 0),
            BoltSpec(id: "b9", holeId: "h9", frostCount: 3),
            BoltSpec(id: "b10", holeId: "h10", frostCount: 0),
            BoltSpec(id: "b11", holeId: "h11", frostCount: 0),
            BoltSpec(id: "b12", holeId: "h12", frostCount: 0),
            BoltSpec(id: "b13", holeId: "h13", frostCount: 0),
            BoltSpec(id: "b14", holeId: "h14", frostCount: 4),
            BoltSpec(id: "b15", holeId: "h15", frostCount: 6),
            BoltSpec(id: "b16", holeId: "h16", frostCount: 0),
        ]
        let planks: [PlankSpec] = [
            PlankSpec(id: "p1", shape: .plate, material: .kurogane, zLayer: 0, x: 0.0, y: -24.0, width: 102.0, height: 74.0, rotation: 0.0, localHoles: [LocalPoint(x: -34.0, y: 20.0), LocalPoint(x: 34.0, y: 20.0), LocalPoint(x: -34.0, y: -20.0), LocalPoint(x: 34.0, y: -20.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 102.0, height: 74.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p2", shape: .tBar, material: .urushi, zLayer: 1, x: 0.0, y: 125.98, width: 120.0, height: 126.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 22.02), LocalPoint(x: 40.0, y: 22.02), LocalPoint(x: 0.0, y: -63.98)], rects: [LocalRect(x: 0.0, y: 22.02, width: 120.0, height: 34.0), LocalRect(x: 0.0, y: -20.98, width: 34.0, height: 126.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p3", shape: .lBracket, material: .hinoki, zLayer: 2, x: -96.42, y: 125.43, width: 114.0, height: 126.0, rotation: 0.0, localHoles: [LocalPoint(x: -17.58, y: 22.58), LocalPoint(x: 56.43, y: 22.58), LocalPoint(x: -17.58, y: -63.42)], rects: [LocalRect(x: 19.43, y: 22.58, width: 114.0, height: 34.0), LocalRect(x: -17.57, y: -20.42, width: 34.0, height: 126.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p4", shape: .lBracket, material: .cedar, zLayer: 3, x: 96.43, y: 125.43, width: 126.0, height: 114.0, rotation: -1.5708, localHoles: [LocalPoint(x: -22.58, y: 17.58), LocalPoint(x: 63.43, y: 17.58), LocalPoint(x: -22.58, y: -56.42)], rects: [LocalRect(x: 20.43, y: 17.58, width: 126.0, height: 34.0), LocalRect(x: -22.57, y: -19.42, width: 34.0, height: 114.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p5", shape: .lBracket, material: .indigo, zLayer: 4, x: -106.81, y: -104.66, width: 78.0, height: 128.0, rotation: 0.0, localHoles: [LocalPoint(x: -7.19, y: -27.34), LocalPoint(x: 30.81, y: -27.34), LocalPoint(x: -7.19, y: 60.66)], rects: [LocalRect(x: 11.81, y: -27.34, width: 78.0, height: 34.0), LocalRect(x: -7.19, y: 16.66, width: 34.0, height: 128.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p6", shape: .lBracket, material: .matcha, zLayer: 5, x: 106.81, y: -104.66, width: 128.0, height: 78.0, rotation: 1.5708, localHoles: [LocalPoint(x: -27.34, y: -7.19), LocalPoint(x: 60.66, y: -7.19), LocalPoint(x: -27.34, y: 30.81)], rects: [LocalRect(x: 16.66, y: -7.19, width: 128.0, height: 34.0), LocalRect(x: -27.34, y: 11.81, width: 34.0, height: 78.0)], keyTargetHoleId: "h19"),
            PlankSpec(id: "p7", shape: .bar, material: .kurogane, zLayer: 6, x: -77.0, y: 52.0, width: 249.77, height: 34.0, rotation: -1.93867, localHoles: [LocalPoint(x: -102.88, y: 0.0), LocalPoint(x: 102.88, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.77, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p8", shape: .bar, material: .walnut, zLayer: 7, x: 77.0, y: 52.0, width: 249.77, height: 34.0, rotation: -1.20292, localHoles: [LocalPoint(x: -102.88, y: 0.0), LocalPoint(x: 102.88, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 249.77, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p9", shape: .bar, material: .kurogane, zLayer: 8, x: -57.0, y: 62.0, width: 158.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.0, y: 0.0), LocalPoint(x: 57.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 158.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p10", shape: .bar, material: .urushi, zLayer: 9, x: 57.0, y: 62.0, width: 158.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -57.0, y: 0.0), LocalPoint(x: 57.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 158.0, height: 34.0)], keyTargetHoleId: nil),
            PlankSpec(id: "p11", shape: .bar, material: .hinoki, zLayer: 10, x: -74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: "h18"),
            PlankSpec(id: "p12", shape: .bar, material: .kurogane, zLayer: 11, x: 74.0, y: -44.0, width: 124.0, height: 34.0, rotation: 0.0, localHoles: [LocalPoint(x: -40.0, y: 0.0), LocalPoint(x: 40.0, y: 0.0)], rects: [LocalRect(x: 0.0, y: 0.0, width: 124.0, height: 34.0)], keyTargetHoleId: nil),
        ]
        return LevelBlueprint(
            number: 54,
            chapter: 6,
            title: "Zen Master's Abyss",
            subtitle: "One opening, twelve interlocking slabs, six-layer frost, mirror decoys — the supreme joinery test.",
            holes: holes,
            bolts: bolts,
            planks: planks,
            parMoves: 37,
            parSeconds: 222,
            isDaily: false,
            dailyDateKey: nil
        )
    }

    static func level(number: Int) -> LevelBlueprint {
        let clamped = max(1, min(campaign.count, number))
        return campaign[clamped - 1]
    }

    static func utcDateKey(for date: Date = Date()) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }

    /// Generates a deterministic, algebraically mirrored & palette-curated Global Daily Zen puzzle.
    static func dailyLevel(for dateKey: String = utcDateKey()) -> LevelBlueprint {
        var hash: UInt64 = 14695981039346656037
        for byte in dateKey.utf8 {
            hash ^= UInt64(byte)
            hash &*= 1099511628211
        }
        var rng = SplitMix64RNG(seed: hash)
        let pool = Array(campaign.dropFirst(15)) // Mid through Nightmare pool for rich daily depth
        let base = pool[rng.nextInt(upperBound: pool.count)]
        let mirrorX = (rng.next() & 1) == 1

        var woodPalette: [PlankMaterial] = [.hinoki, .cedar, .walnut, .urushi, .indigo, .matcha]
        for i in stride(from: woodPalette.count - 1, through: 1, by: -1) {
            let j = rng.nextInt(upperBound: i + 1)
            woodPalette.swapAt(i, j)
        }
        let originalWood: [PlankMaterial] = [.hinoki, .cedar, .walnut, .urushi, .indigo, .matcha]
        func remapMaterial(_ m: PlankMaterial) -> PlankMaterial {
            if m == .kurogane { return .kurogane }
            if let idx = originalWood.firstIndex(of: m) { return woodPalette[idx] }
            return m
        }

        let holes = base.holes.map { h in
            BoardHoleSpec(id: h.id, x: mirrorX ? -h.x : h.x, y: h.y, initiallyLocked: h.initiallyLocked)
        }
        let planks = base.planks.map { p in
            PlankSpec(
                id: p.id, shape: p.shape, material: remapMaterial(p.material), zLayer: p.zLayer,
                x: mirrorX ? -p.x : p.x, y: p.y, width: p.width, height: p.height,
                rotation: mirrorX ? -p.rotation : p.rotation,
                localHoles: p.localHoles.map { LocalPoint(x: mirrorX ? -$0.x : $0.x, y: $0.y) },
                rects: p.rects.map { LocalRect(x: mirrorX ? -$0.x : $0.x, y: $0.y, width: $0.width, height: $0.height) },
                keyTargetHoleId: p.keyTargetHoleId
            )
        }

        return LevelBlueprint(
            number: 0, chapter: base.chapter, title: "Daily Zen",
            subtitle: "Inspired by \(base.title) · \(dateKey) UTC",
            holes: holes, bolts: base.bolts, planks: planks,
            parMoves: base.parMoves, parSeconds: base.parSeconds,
            isDaily: true, dailyDateKey: dateKey
        )
    }
}
