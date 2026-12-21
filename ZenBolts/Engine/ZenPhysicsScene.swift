import SpriteKit
import UIKit

/// Full 2D rigid-body Wood Nuts & Bolts physics engine running on SpriteKit (60/120fps).
/// Logical coordinate space: 360 x 480 centered at (0, 0), +Y up.
///
/// Collision Bitmask Layout (32-bit):
/// - Bits  0...11 : Unique per-plank category bits (up to 12 planks per level)
/// - Bits 12...29 : Unique per-bolt static peg collider bits (up to 18 bolts per level)
/// - Bit       30 : Open-bottom U-shaped board side/top walls
final class ZenPhysicsScene: SKScene, SKPhysicsContactDelegate {

    static let boardSize = CGSize(width: 360, height: 480)
    private static let wallCategory: UInt32 = 1 << 30
    private static let allPlanksMask: UInt32 = 0x0000_0FFF
    private static let allBoltsMask: UInt32 = 0x3FFF_F000
    private static let boltColliderRadius: CGFloat = 11.2
    private static let holeAlignTolerance: CGFloat = 15.5
    private static let boltClearanceRadius: CGFloat = 10.0
    private static let touchHitRadius: CGFloat = 25.0

    // MARK: - Live Runtime State Types

    private final class LiveHole {
        let id: String
        let position: CGPoint
        var isLocked: Bool
        var isDrilled: Bool
        var occupyingBoltId: String?

        let socketNode: SKSpriteNode
        let lockNode: SKSpriteNode
        let highlightRing: SKSpriteNode

        init(
            id: String,
            position: CGPoint,
            isLocked: Bool,
            isDrilled: Bool,
            socketNode: SKSpriteNode,
            lockNode: SKSpriteNode,
            highlightRing: SKSpriteNode
        ) {
            self.id = id
            self.position = position
            self.isLocked = isLocked
            self.isDrilled = isDrilled
            self.socketNode = socketNode
            self.lockNode = lockNode
            self.highlightRing = highlightRing
        }
    }

    private final class LiveBolt {
        let id: String
        let slotIndex: Int
        var holeId: String
        var frostCount: Int
        var isExtracted: Bool = false

        let container: SKNode
        let headSprite: SKSpriteNode
        let frostSprite: SKSpriteNode
        let frostLabel: SKLabelNode
        /// Static physical brass peg protruding from the pegboard so unpinned planks physically collide & rest on it!
        let pegNode: SKNode
        var joints: [(plankId: String, joint: SKPhysicsJointPin)] = []
        /// Set of plank IDs that currently have physical solid collision enabled with this bolt.
        var collidingPlankIds: Set<String> = []

        var categoryBit: UInt32 {
            UInt32(1) << UInt32(12 + min(17, max(0, slotIndex)))
        }

        init(
            id: String,
            slotIndex: Int,
            holeId: String,
            frostCount: Int,
            container: SKNode,
            headSprite: SKSpriteNode,
            frostSprite: SKSpriteNode,
            frostLabel: SKLabelNode,
            pegNode: SKNode
        ) {
            self.id = id
            self.slotIndex = slotIndex
            self.holeId = holeId
            self.frostCount = frostCount
            self.container = container
            self.headSprite = headSprite
            self.frostSprite = frostSprite
            self.frostLabel = frostLabel
            self.pegNode = pegNode
        }
    }

    private final class LivePlank {
        let spec: PlankSpec
        let slotIndex: Int
        let node: SKSpriteNode
        var keyBadgeNode: SKSpriteNode?
        var isCleared: Bool = false

        var categoryBit: UInt32 {
            UInt32(1) << UInt32(min(11, max(0, slotIndex)))
        }

        init(spec: PlankSpec, slotIndex: Int, node: SKSpriteNode, keyBadgeNode: SKSpriteNode?) {
            self.spec = spec
            self.slotIndex = slotIndex
            self.node = node
            self.keyBadgeNode = keyBadgeNode
        }
    }

    private struct SceneSnapshot {
        struct PlankState {
            let id: String
            let position: CGPoint
            let rotation: CGFloat
            let isCleared: Bool
        }
        struct BoltState {
            let id: String
            let holeId: String
            let frostCount: Int
            let isExtracted: Bool
        }
        struct HoleState {
            let id: String
            let x: CGFloat
            let y: CGFloat
            let isLocked: Bool
            let isDrilled: Bool
        }
        let planks: [PlankState]
        let bolts: [BoltState]
        let holes: [HoleState]
        let moves: Int
        let fallenCount: Int
        let boostersUsed: Int
    }

    // MARK: - Scene Properties & Callbacks

    var onHUDChanged: ((GameHUDState) -> Void)?
    var onConsumeBooster: ((BoosterTool) -> Bool)?
    var onVictory: ((Int, Int) -> Void)?

    private var blueprint: LevelBlueprint
    private var boardTheme: BoardTheme

    private var boardBackgroundNode: SKSpriteNode?
    private let boardAnchorNode = SKNode()
    private var hintOverlayNode: SKNode?

    private var holes: [String: LiveHole] = [:]
    private var holeOrder: [String] = []
    private var bolts: [String: LiveBolt] = [:]
    private var boltOrder: [String] = []
    private var planks: [String: LivePlank] = [:]
    private var plankOrder: [String] = []

    private var selectedBoltId: String?
    private var activeMode: ActiveInteractionMode = .normal
    private var undoStack: [SceneSnapshot] = []

    private var movesCount: Int = 0
    private var fallenCount: Int = 0
    private var boostersUsed: Int = 0
    private var hasMovedOnce: Bool = false
    private var victoryTriggered: Bool = false
    private var drilledCounter: Int = 0
    private var lastHighlightRefresh: TimeInterval = 0
    private var statusMessage: String?

    // MARK: - Initialization

    init(blueprint: LevelBlueprint, theme: BoardTheme) {
        self.blueprint = blueprint
        self.boardTheme = theme
        super.init(size: ZenPhysicsScene.boardSize)
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        self.scaleMode = .aspectFit
        self.backgroundColor = .clear
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didMove(to view: SKView) {
        super.didMove(to: view)
        physicsWorld.gravity = CGVector(dx: 0, dy: -15.2)
        physicsWorld.speed = 1.0
        physicsWorld.contactDelegate = self
        rebuildLevel()
    }

    func updateTheme(_ newTheme: BoardTheme) {
        guard newTheme != boardTheme else { return }
        boardTheme = newTheme
        boardBackgroundNode?.texture = ZenTextureFactory.shared.pegboardTexture(theme: newTheme, size: size)
    }

    func loadLevel(_ newBlueprint: LevelBlueprint, theme: BoardTheme) {
        self.blueprint = newBlueprint
        self.boardTheme = theme
        rebuildLevel()
    }

    func restartLevel() {
        rebuildLevel()
    }

    func setInteractionMode(_ mode: ActiveInteractionMode) {
        activeMode = (activeMode == mode) ? .normal : mode
        deselectBolt(animated: true)
        clearHintOverlay()
        switch activeMode {
        case .normal:
            statusMessage = nil
        case .drill:
            statusMessage = "Tap any open wooden area on the board to drill a new socket."
        case .extract:
            statusMessage = "Tap any unfrosted brass bolt to extract it permanently."
        }
        refreshOpenHoleHighlights()
        refreshExtractHighlights()
        emitHUD()
    }

    func performUndo() -> Bool {
        guard let snap = undoStack.popLast(), !victoryTriggered else { return false }
        if let consume = onConsumeBooster, !consume(.undo) {
            undoStack.append(snap)
            return false
        }
        clearHintOverlay()
        deselectBolt(animated: false)
        activeMode = .normal
        statusMessage = nil
        restoreSnapshot(snap)
        boostersUsed += 1
        SoundManager.shared.playUnscrew()
        HapticsManager.shared.boltLift()
        emitHUD()
        return true
    }

    func triggerHint() -> Bool {
        guard !victoryTriggered else { return false }
        guard let suggestion = computeSmartHint() else {
            statusMessage = "No open moves left — try Drill or Extract!"
            SoundManager.shared.playBlockedThud()
            HapticsManager.shared.blockedTap()
            emitHUD()
            return false
        }
        if let consume = onConsumeBooster, !consume(.hint) {
            return false
        }
        boostersUsed += 1
        activeMode = .normal
        deselectBolt(animated: true)
        showHintVisual(boltId: suggestion.boltId, targetHoleId: suggestion.holeId)
        statusMessage = "Move the highlighted brass bolt to the golden socket."
        SoundManager.shared.playSoftChime()
        HapticsManager.shared.boltLift()
        emitHUD()
        return true
    }

    // MARK: - Build & Reset Scene

    private func rebuildLevel() {
        physicsWorld.removeAllJoints()
        removeAllActions()
        removeAllChildren()

        holes.removeAll()
        holeOrder.removeAll()
        bolts.removeAll()
        boltOrder.removeAll()
        planks.removeAll()
        plankOrder.removeAll()
        undoStack.removeAll()

        selectedBoltId = nil
        activeMode = .normal
        movesCount = 0
        fallenCount = 0
        boostersUsed = 0
        hasMovedOnce = false
        victoryTriggered = false
        drilledCounter = 0
        statusMessage = nil

        setupBoardAndWalls()

        for hSpec in blueprint.holes {
            createHoleNode(id: hSpec.id, at: hSpec.cgPoint, isLocked: hSpec.initiallyLocked, isDrilled: false)
        }

        for (idx, pSpec) in blueprint.planks.enumerated() {
            createPlankNode(spec: pSpec, slotIndex: idx, position: CGPoint(x: pSpec.x, y: pSpec.y), rotation: CGFloat(pSpec.rotation))
        }

        for (idx, bSpec) in blueprint.bolts.enumerated() {
            createBoltNode(id: bSpec.id, slotIndex: idx, holeId: bSpec.holeId, frostCount: bSpec.frostCount)
        }

        attachAllBoltPinJoints()
        rebuildAllCollisionMasks(forceRecompute: true)
        refreshOpenHoleHighlights()
        emitHUD()
    }

    private func setupBoardAndWalls() {
        let bgTex = ZenTextureFactory.shared.pegboardTexture(theme: boardTheme, size: size)
        let bg = SKSpriteNode(texture: bgTex, size: size)
        bg.position = .zero
        bg.zPosition = -100
        addChild(bg)
        boardBackgroundNode = bg

        boardAnchorNode.position = .zero
        let anchorBody = SKPhysicsBody(circleOfRadius: 4)
        anchorBody.isDynamic = false
        anchorBody.categoryBitMask = 0
        anchorBody.collisionBitMask = 0
        anchorBody.contactTestBitMask = 0
        boardAnchorNode.physicsBody = anchorBody
        addChild(boardAnchorNode)

        // Subtle side guide rails & ceiling ONLY — bottom is completely open so planks tumble out!
        let wallNode = SKNode()
        let wallPath = CGMutablePath()
        wallPath.move(to: CGPoint(x: -222, y: -260))
        wallPath.addLine(to: CGPoint(x: -222, y: 290))
        wallPath.addLine(to: CGPoint(x: 222, y: 290))
        wallPath.addLine(to: CGPoint(x: 222, y: -260))
        let wallsBody = SKPhysicsBody(edgeChainFrom: wallPath)
        wallsBody.isDynamic = false
        wallsBody.categoryBitMask = ZenPhysicsScene.wallCategory
        wallsBody.collisionBitMask = ZenPhysicsScene.allPlanksMask
        wallsBody.restitution = 0.2
        wallNode.physicsBody = wallsBody
        addChild(wallNode)
    }

    private func createHoleNode(id: String, at pos: CGPoint, isLocked: Bool, isDrilled: Bool) {
        let factory = ZenTextureFactory.shared

        let socket = SKSpriteNode(texture: factory.boardHoleTexture(), size: CGSize(width: 28, height: 28))
        socket.position = pos
        socket.zPosition = -40
        addChild(socket)

        let lockSprite = SKSpriteNode(texture: factory.lockedSocketTexture(), size: CGSize(width: 31, height: 31))
        lockSprite.position = pos
        lockSprite.zPosition = -35
        lockSprite.isHidden = !isLocked
        addChild(lockSprite)

        let highlight = SKSpriteNode(texture: factory.openHoleRingTexture(), size: CGSize(width: 36, height: 36))
        highlight.position = pos
        highlight.zPosition = 260
        highlight.alpha = 0
        addChild(highlight)

        let live = LiveHole(
            id: id,
            position: pos,
            isLocked: isLocked,
            isDrilled: isDrilled,
            socketNode: socket,
            lockNode: lockSprite,
            highlightRing: highlight
        )
        holes[id] = live
        holeOrder.append(id)
    }

    private func createPlankNode(spec: PlankSpec, slotIndex: Int, position: CGPoint, rotation: CGFloat) {
        let (tex, anchor) = ZenTextureFactory.shared.plankTexture(for: spec)
        let node = SKSpriteNode(texture: tex)
        node.anchorPoint = anchor
        node.position = position
        node.zRotation = rotation
        node.zPosition = CGFloat(spec.zLayer * 8 + 10)
        node.name = "plank:\(spec.id)"

        let body: SKPhysicsBody
        if spec.rects.count == 1, let r = spec.rects.first {
            body = SKPhysicsBody(
                rectangleOf: CGSize(width: max(8, r.width - 2.0), height: max(8, r.height - 2.0)),
                center: CGPoint(x: r.x, y: r.y)
            )
        } else {
            let subBodies = spec.rects.map { r in
                SKPhysicsBody(
                    rectangleOf: CGSize(width: max(8, r.width - 2.0), height: max(8, r.height - 2.0)),
                    center: CGPoint(x: r.x, y: r.y)
                )
            }
            body = SKPhysicsBody(bodies: subBodies)
        }

        let plankBit: UInt32 = UInt32(1) << UInt32(min(11, max(0, slotIndex)))
        body.isDynamic = true
        body.affectedByGravity = true
        body.allowsRotation = true
        body.density = spec.material.density
        body.friction = 0.28
        body.restitution = 0.14
        body.linearDamping = 0.16
        body.angularDamping = 0.40
        body.categoryBitMask = plankBit
        body.collisionBitMask = ZenPhysicsScene.wallCategory
        body.contactTestBitMask = ZenPhysicsScene.allPlanksMask | ZenPhysicsScene.allBoltsMask
        node.physicsBody = body

        var keyBadge: SKSpriteNode? = nil
        if spec.keyTargetHoleId != nil {
            let badge = SKSpriteNode(
                texture: ZenTextureFactory.shared.brassKeyMedallionTexture(),
                size: CGSize(width: 24, height: 24)
            )
            badge.position = bestKeyBadgeLocalPosition(for: spec)
            badge.zPosition = 2
            node.addChild(badge)
            keyBadge = badge
        }

        addChild(node)
        planks[spec.id] = LivePlank(spec: spec, slotIndex: slotIndex, node: node, keyBadgeNode: keyBadge)
        plankOrder.append(spec.id)
    }

    private func bestKeyBadgeLocalPosition(for spec: PlankSpec) -> CGPoint {
        let originClear = spec.localHoles.allSatisfy { hypot($0.x, $0.y) > 20.0 }
        if originClear { return .zero }
        if spec.localHoles.count >= 2 {
            let a = spec.localHoles[0]
            let b = spec.localHoles[1]
            let mid = CGPoint(x: (a.x + b.x) / 2.0, y: (a.y + b.y) / 2.0)
            if spec.localHoles.allSatisfy({ hypot(Double(mid.x) - $0.x, Double(mid.y) - $0.y) > 18.0 }) {
                return mid
            }
        }
        return .zero
    }

    private func createBoltNode(id: String, slotIndex: Int, holeId: String, frostCount: Int) {
        guard let hole = holes[holeId] else { return }
        hole.occupyingBoltId = id

        let container = SKNode()
        container.position = hole.position
        container.zPosition = 120

        let head = SKSpriteNode(
            texture: ZenTextureFactory.shared.brassBoltTexture(selected: false),
            size: CGSize(width: 34, height: 34)
        )
        container.addChild(head)

        let frostSprite = SKSpriteNode(
            texture: ZenTextureFactory.shared.frostCapTextureImage(),
            size: CGSize(width: 36, height: 36)
        )
        frostSprite.zPosition = 3
        frostSprite.isHidden = (frostCount <= 0)
        container.addChild(frostSprite)

        let frostLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        frostLabel.fontSize = 13
        frostLabel.fontColor = UIColor(red: 0.10, green: 0.25, blue: 0.40, alpha: 1)
        frostLabel.verticalAlignmentMode = .center
        frostLabel.horizontalAlignmentMode = .center
        frostLabel.text = "\(frostCount)"
        frostLabel.zPosition = 4
        frostLabel.isHidden = (frostCount <= 0)
        container.addChild(frostLabel)
        addChild(container)

        // Solid static circular peg collider protruding from the board so falling/swinging planks cannot pass through bolts!
        let pegNode = SKNode()
        pegNode.position = hole.position
        pegNode.name = "bolt:\(id)"
        let pegBody = SKPhysicsBody(circleOfRadius: ZenPhysicsScene.boltColliderRadius)
        pegBody.isDynamic = false
        pegBody.friction = 0.22
        pegBody.restitution = 0.12
        pegBody.categoryBitMask = UInt32(1) << UInt32(12 + min(17, max(0, slotIndex)))
        pegBody.collisionBitMask = 0
        pegBody.contactTestBitMask = ZenPhysicsScene.allPlanksMask
        pegNode.physicsBody = pegBody
        addChild(pegNode)

        let live = LiveBolt(
            id: id,
            slotIndex: slotIndex,
            holeId: holeId,
            frostCount: frostCount,
            container: container,
            headSprite: head,
            frostSprite: frostSprite,
            frostLabel: frostLabel,
            pegNode: pegNode
        )
        bolts[id] = live
        boltOrder.append(id)
    }

    // MARK: - Pin Joint & Exact Solid Bolt Collision Filtering

    private func attachAllBoltPinJoints() {
        for bid in boltOrder {
            if let bolt = bolts[bid], !bolt.isExtracted {
                attachPinJoints(for: bolt)
            }
        }
    }

    private func attachPinJoints(for bolt: LiveBolt) {
        guard let hole = holes[bolt.holeId], let anchorBody = boardAnchorNode.physicsBody else { return }
        detachPinJoints(for: bolt)

        for pid in plankOrder {
            guard let plank = planks[pid], !plank.isCleared, let plankBody = plank.node.physicsBody else { continue }
            if plankHasAlignedHole(plank, atWorldPoint: hole.position) {
                let pin = SKPhysicsJointPin.joint(withBodyA: anchorBody, bodyB: plankBody, anchor: hole.position)
                pin.frictionTorque = 0.08
                physicsWorld.add(pin)
                bolt.joints.append((plank.spec.id, pin))
            }
        }
    }

    private func detachPinJoints(for bolt: LiveBolt) {
        for entry in bolt.joints {
            physicsWorld.remove(entry.joint)
        }
        bolt.joints.removeAll()
    }

    /// Recomputes exact per-plank & per-bolt collision masks so:
    /// 1. Same-layer planks collide solidly with each other.
    /// 2. Every installed brass bolt physically blocks & supports every plank it does NOT pin
    ///    (once clear of the plank body so Box2D never experiences penetration explosions!).
    private func rebuildAllCollisionMasks(forceRecompute: Bool) {
        // Precompute same-layer plank masks
        var plankMasks: [String: UInt32] = [:]
        for pid in plankOrder {
            guard let p = planks[pid], !p.isCleared else { continue }
            var mask: UInt32 = ZenPhysicsScene.wallCategory
            for otherId in plankOrder where otherId != pid {
                if let other = planks[otherId], !other.isCleared, other.spec.zLayer == p.spec.zLayer {
                    mask |= other.categoryBit
                }
            }
            plankMasks[pid] = mask
        }

        // Pair every active bolt with every active plank
        for bid in boltOrder {
            guard let bolt = bolts[bid] else { continue }
            if bolt.isExtracted {
                bolt.collidingPlankIds.removeAll()
                bolt.pegNode.physicsBody?.categoryBitMask = 0
                bolt.pegNode.physicsBody?.collisionBitMask = 0
                continue
            }

            let pinnedIds = Set(bolt.joints.map { $0.plankId })
            if forceRecompute {
                bolt.collidingPlankIds.removeAll()
            } else {
                // Remove any newly pinned or cleared planks immediately
                bolt.collidingPlankIds.subtract(pinnedIds)
            }

            let pegPos = bolt.pegNode.position
            var boltMask: UInt32 = 0

            for pid in plankOrder {
                guard let plank = planks[pid], !plank.isCleared else { continue }
                if pinnedIds.contains(pid) { continue }

                if bolt.collidingPlankIds.contains(pid) {
                    // Already solid & colliding — keep solid!
                    boltMask |= plank.categoryBit
                    plankMasks[pid, default: ZenPhysicsScene.wallCategory] |= bolt.categoryBit
                } else {
                    // Enable solid collision as soon as bolt circle is clear of plank's solid OBB
                    let d = distanceFromPlankOBB(plank, toWorldPoint: pegPos)
                    if d >= ZenPhysicsScene.boltColliderRadius - 0.5 {
                        bolt.collidingPlankIds.insert(pid)
                        boltMask |= plank.categoryBit
                        plankMasks[pid, default: ZenPhysicsScene.wallCategory] |= bolt.categoryBit
                    }
                }
            }

            bolt.pegNode.physicsBody?.categoryBitMask = bolt.categoryBit
            bolt.pegNode.physicsBody?.collisionBitMask = boltMask
        }

        // Apply final collision masks to every plank body
        for pid in plankOrder {
            guard let plank = planks[pid], !plank.isCleared else { continue }
            plank.node.physicsBody?.collisionBitMask = plankMasks[pid] ?? ZenPhysicsScene.wallCategory
        }
    }

    private func wakeAllActivePlanks() {
        for pid in plankOrder {
            guard let plank = planks[pid], !plank.isCleared, let body = plank.node.physicsBody else { continue }
            body.isResting = false
            let pins = remainingPinCount(forPlankId: pid)
            if pins <= 1 {
                body.applyImpulse(CGVector(dx: 0, dy: -0.45))
                if pins == 1 {
                    body.applyAngularImpulse(0.0006)
                }
            }
        }
    }

    private func remainingPinCount(forPlankId plankId: String) -> Int {
        var count = 0
        for bolt in bolts.values where !bolt.isExtracted {
            if bolt.joints.contains(where: { $0.plankId == plankId }) {
                count += 1
            }
        }
        return count
    }

    // MARK: - Live Geometry & Blocking Tests

    private func worldToPlankLocal(_ worldPt: CGPoint, plank: LivePlank) -> CGPoint {
        let dx = worldPt.x - plank.node.position.x
        let dy = worldPt.y - plank.node.position.y
        let angle = -plank.node.zRotation
        let c = cos(angle)
        let s = sin(angle)
        return CGPoint(x: dx * c - dy * s, y: dx * s + dy * c)
    }

    private func distanceFromPlankOBB(_ plank: LivePlank, toWorldPoint pt: CGPoint) -> CGFloat {
        let local = worldToPlankLocal(pt, plank: plank)
        var minDist = CGFloat.greatestFiniteMagnitude
        for r in plank.spec.rects {
            let halfW = CGFloat(r.width) / 2.0 - 1.0
            let halfH = CGFloat(r.height) / 2.0 - 1.0
            let cx = max(CGFloat(r.x) - halfW, min(local.x, CGFloat(r.x) + halfW))
            let cy = max(CGFloat(r.y) - halfH, min(local.y, CGFloat(r.y) + halfH))
            let d = hypot(local.x - cx, local.y - cy)
            if d < minDist { minDist = d }
        }
        return minDist
    }

    private func plankHasAlignedHole(_ plank: LivePlank, atWorldPoint pt: CGPoint) -> Bool {
        let local = worldToPlankLocal(pt, plank: plank)
        for h in plank.spec.localHoles {
            if hypot(local.x - CGFloat(h.x), local.y - CGFloat(h.y)) <= ZenPhysicsScene.holeAlignTolerance {
                return true
            }
        }
        return false
    }

    private func plankBlocksPoint(_ plank: LivePlank, worldPoint pt: CGPoint, ignoreAlignedHoles: Bool) -> Bool {
        if !ignoreAlignedHoles && plankHasAlignedHole(plank, atWorldPoint: pt) {
            return false
        }
        return distanceFromPlankOBB(plank, toWorldPoint: pt) <= ZenPhysicsScene.boltClearanceRadius
    }

    private func isHoleAvailableForBolt(_ hole: LiveHole) -> Bool {
        guard !hole.isLocked, hole.occupyingBoltId == nil else { return false }
        for plank in planks.values where !plank.isCleared {
            if plankBlocksPoint(plank, worldPoint: hole.position, ignoreAlignedHoles: false) {
                return false
            }
        }
        return true
    }

    // MARK: - Touch Handling (iPhone & iPad)

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard !victoryTriggered, let touch = touches.first else { return }
        let pt = touch.location(in: self)

        switch activeMode {
        case .drill:
            handleDrillTap(at: pt)
        case .extract:
            handleExtractTap(at: pt)
        case .normal:
            handleNormalTap(at: pt)
        }
    }

    private func handleNormalTap(at pt: CGPoint) {
        if let tappedBolt = nearestBolt(to: pt, maxDist: ZenPhysicsScene.touchHitRadius) {
            clearHintOverlay()
            if tappedBolt.frostCount > 0 {
                shakeNode(tappedBolt.container)
                statusMessage = "Frosted bolt — drop \(tappedBolt.frostCount) more plank\(tappedBolt.frostCount == 1 ? "" : "s") to thaw!"
                SoundManager.shared.playBlockedThud()
                HapticsManager.shared.blockedTap()
                emitHUD()
                return
            }

            if selectedBoltId == tappedBolt.id {
                deselectBolt(animated: true)
                SoundManager.shared.playScrewIn()
                HapticsManager.shared.boltFasten()
            } else {
                deselectBolt(animated: true)
                selectBolt(tappedBolt)
                SoundManager.shared.playUnscrew()
                HapticsManager.shared.boltLift()
            }
            statusMessage = nil
            refreshOpenHoleHighlights()
            emitHUD()
            return
        }

        if let selId = selectedBoltId, let bolt = bolts[selId] {
            if let targetHole = nearestHole(to: pt, maxDist: ZenPhysicsScene.touchHitRadius + 4.0) {
                if targetHole.occupyingBoltId != nil { return }
                if targetHole.isLocked {
                    shakeNode(targetHole.lockNode)
                    pulseErrorRing(at: targetHole.position)
                    statusMessage = "Locked socket — drop the brass-key plank to unlock it."
                    SoundManager.shared.playBlockedThud()
                    HapticsManager.shared.blockedTap()
                    emitHUD()
                    return
                }
                if !isHoleAvailableForBolt(targetHole) {
                    pulseErrorRing(at: targetHole.position)
                    statusMessage = "Socket is blocked by an overlapping plank."
                    SoundManager.shared.playBlockedThud()
                    HapticsManager.shared.blockedTap()
                    emitHUD()
                    return
                }

                clearHintOverlay()
                moveBolt(bolt, to: targetHole)
                return
            } else {
                deselectBolt(animated: true)
                SoundManager.shared.playScrewIn()
                refreshOpenHoleHighlights()
                emitHUD()
            }
        }
    }

    private func handleDrillTap(at pt: CGPoint) {
        guard abs(pt.x) <= 152, abs(pt.y) <= 206 else {
            pulseErrorRing(at: pt)
            statusMessage = "Tap inside the Hinoki pegboard to drill a socket."
            SoundManager.shared.playBlockedThud()
            HapticsManager.shared.blockedTap()
            emitHUD()
            return
        }

        for hole in holes.values {
            if hypot(hole.position.x - pt.x, hole.position.y - pt.y) < 34.0 {
                pulseErrorRing(at: pt)
                statusMessage = "Too close to an existing socket — choose clear wood."
                SoundManager.shared.playBlockedThud()
                HapticsManager.shared.blockedTap()
                emitHUD()
                return
            }
        }

        for plank in planks.values where !plank.isCleared {
            if plankBlocksPoint(plank, worldPoint: pt, ignoreAlignedHoles: true) {
                pulseErrorRing(at: pt)
                statusMessage = plank.spec.material.isMetal
                    ? "Cannot drill through forged Kurogane iron!"
                    : "Choose an unobstructed spot of bare wood to drill."
                SoundManager.shared.playBlockedThud()
                HapticsManager.shared.blockedTap()
                emitHUD()
                return
            }
        }

        guard let consume = onConsumeBooster, consume(.drill) else {
            activeMode = .normal
            emitHUD()
            return
        }

        pushSnapshot()
        drilledCounter += 1
        let newId = "drilled_\(drilledCounter)"
        createHoleNode(id: newId, at: pt, isLocked: false, isDrilled: true)

        if let newHole = holes[newId] {
            newHole.socketNode.setScale(0.1)
            newHole.socketNode.run(SKAction.scale(to: 1.0, duration: 0.22))
        }
        spawnParticles(at: pt, color: UIColor(red: 0.85, green: 0.69, blue: 0.45, alpha: 1), count: 14)

        boostersUsed += 1
        activeMode = .normal
        statusMessage = "New socket drilled!"
        SoundManager.shared.playDrillHole()
        HapticsManager.shared.drillOrExtract()
        refreshOpenHoleHighlights()
        emitHUD()
    }

    private func handleExtractTap(at pt: CGPoint) {
        guard let bolt = nearestBolt(to: pt, maxDist: ZenPhysicsScene.touchHitRadius + 4.0) else {
            pulseErrorRing(at: pt)
            statusMessage = "Tap an unfrosted brass bolt to extract it."
            SoundManager.shared.playBlockedThud()
            HapticsManager.shared.blockedTap()
            emitHUD()
            return
        }

        if bolt.frostCount > 0 {
            shakeNode(bolt.container)
            statusMessage = "Cannot extract a frosted bolt — thaw it first!"
            SoundManager.shared.playBlockedThud()
            HapticsManager.shared.blockedTap()
            emitHUD()
            return
        }

        guard let consume = onConsumeBooster, consume(.extract) else {
            activeMode = .normal
            emitHUD()
            return
        }

        pushSnapshot()
        clearHintOverlay()

        if let oldHole = holes[bolt.holeId] {
            oldHole.occupyingBoltId = nil
        }
        detachPinJoints(for: bolt)
        bolt.isExtracted = true
        rebuildAllCollisionMasks(forceRecompute: false)
        wakeAllActivePlanks()

        let burstPos = bolt.container.position
        spawnParticles(at: burstPos, color: UIColor(red: 0.95, green: 0.78, blue: 0.34, alpha: 1), count: 16)

        bolt.container.run(SKAction.sequence([
            SKAction.group([
                SKAction.scale(to: 1.35, duration: 0.14),
                SKAction.rotate(byAngle: .pi * 1.5, duration: 0.14),
                SKAction.fadeOut(withDuration: 0.16)
            ]),
            SKAction.hide()
        ]))

        boostersUsed += 1
        hasMovedOnce = true
        activeMode = .normal
        statusMessage = "Brass bolt extracted!"
        SoundManager.shared.playExtractBolt()
        HapticsManager.shared.drillOrExtract()
        refreshExtractHighlights()
        refreshOpenHoleHighlights()
        emitHUD()
    }

    // MARK: - Core Bolt Movement

    private func selectBolt(_ bolt: LiveBolt) {
        selectedBoltId = bolt.id
        bolt.headSprite.texture = ZenTextureFactory.shared.brassBoltTexture(selected: true)
        bolt.container.zPosition = 180
        bolt.headSprite.removeAllActions()
        bolt.headSprite.run(SKAction.group([
            SKAction.moveTo(y: 9.0, duration: 0.14),
            SKAction.scale(to: 1.15, duration: 0.14),
            SKAction.rotate(byAngle: -.pi * 0.85, duration: 0.16)
        ]))
    }

    private func deselectBolt(animated: Bool) {
        guard let selId = selectedBoltId, let bolt = bolts[selId] else { return }
        selectedBoltId = nil
        bolt.headSprite.texture = ZenTextureFactory.shared.brassBoltTexture(selected: false)
        bolt.container.zPosition = 120
        bolt.headSprite.removeAllActions()
        if animated {
            bolt.headSprite.run(SKAction.group([
                SKAction.moveTo(y: 0.0, duration: 0.12),
                SKAction.scale(to: 1.0, duration: 0.12),
                SKAction.rotate(byAngle: .pi * 0.85, duration: 0.14)
            ]))
        } else {
            bolt.headSprite.position = .zero
            bolt.headSprite.setScale(1.0)
        }
    }

    private func moveBolt(_ bolt: LiveBolt, to targetHole: LiveHole) {
        pushSnapshot()

        if let oldHole = holes[bolt.holeId] {
            oldHole.occupyingBoltId = nil
        }

        detachPinJoints(for: bolt)

        bolt.holeId = targetHole.id
        targetHole.occupyingBoltId = bolt.id
        bolt.pegNode.position = targetHole.position
        bolt.collidingPlankIds.removeAll()
        selectedBoltId = nil
        movesCount += 1
        hasMovedOnce = true
        statusMessage = nil

        attachPinJoints(for: bolt)
        rebuildAllCollisionMasks(forceRecompute: false)
        wakeAllActivePlanks()

        bolt.headSprite.texture = ZenTextureFactory.shared.brassBoltTexture(selected: false)
        bolt.container.zPosition = 180
        bolt.container.removeAllActions()
        let moveAction = SKAction.move(to: targetHole.position, duration: 0.15)
        moveAction.timingMode = .easeOut
        bolt.container.run(SKAction.sequence([
            moveAction,
            SKAction.run { bolt.container.zPosition = 120 }
        ]))

        bolt.headSprite.removeAllActions()
        bolt.headSprite.run(SKAction.group([
            SKAction.moveTo(y: 0.0, duration: 0.16),
            SKAction.scale(to: 1.0, duration: 0.16),
            SKAction.rotate(byAngle: .pi * 1.1, duration: 0.16)
        ]))

        SoundManager.shared.playScrewIn()
        HapticsManager.shared.boltFasten()
        refreshOpenHoleHighlights()
        emitHUD()
    }

    // MARK: - Physics Loop & Plank Clearance

    override func update(_ currentTime: TimeInterval) {
        super.update(currentTime)
        guard !victoryTriggered else { return }

        // Enable solid bolt collision for any plank that just swung clear of an unpinned bolt
        rebuildAllCollisionMasks(forceRecompute: false)

        var newlyCleared: [LivePlank] = []
        for plank in planks.values where !plank.isCleared {
            if plank.node.position.y < -275 || abs(plank.node.position.x) > 290 {
                newlyCleared.append(plank)
            }
        }

        if !newlyCleared.isEmpty {
            for plank in newlyCleared {
                handlePlankCleared(plank)
            }
            rebuildAllCollisionMasks(forceRecompute: false)
            refreshOpenHoleHighlights()
            emitHUD()
        }

        // Natural wood asymmetry: prevent an unpinned plank from balancing indefinitely on ONE single pinhead
        // (2+ bolts below still hold the plank 100% solidly!).
        for plank in planks.values where !plank.isCleared {
            guard let body = plank.node.physicsBody,
                  remainingPinCount(forPlankId: plank.spec.id) == 0,
                  abs(body.velocity.dy) < 20,
                  abs(body.angularVelocity) < 0.14 else { continue }
            var supportCount = 0
            var lastSupX: CGFloat = 0
            for bolt in bolts.values where !bolt.isExtracted && bolt.collidingPlankIds.contains(plank.spec.id) {
                let pegPos = bolt.pegNode.position
                if pegPos.y < plank.node.position.y + 4 && distanceFromPlankOBB(plank, toWorldPoint: pegPos) <= ZenPhysicsScene.boltColliderRadius + 4.5 {
                    supportCount += 1
                    lastSupX = pegPos.x
                }
            }
            if supportCount == 1 && abs(lastSupX - plank.node.position.x) < 22 {
                let dir: CGFloat = (lastSupX <= plank.node.position.x) ? 1.0 : -1.0
                body.isResting = false
                body.applyAngularImpulse(dir * 0.0024)
                body.applyImpulse(CGVector(dx: dir * 0.35, dy: -0.15))
            }
        }

        if selectedBoltId != nil && (currentTime - lastHighlightRefresh) > 0.12 {
            lastHighlightRefresh = currentTime
            refreshOpenHoleHighlights()
        }
    }

    private func handlePlankCleared(_ plank: LivePlank) {
        plank.isCleared = true
        let exitX = max(-150, min(150, plank.node.position.x))
        let exitPoint = CGPoint(x: exitX, y: -230)

        for bolt in bolts.values {
            bolt.joints.removeAll { entry in
                if entry.plankId == plank.spec.id {
                    physicsWorld.remove(entry.joint)
                    return true
                }
                return false
            }
            bolt.collidingPlankIds.remove(plank.spec.id)
        }

        plank.node.removeFromParent()

        let particleColor = ZenTextureFactory.shared.palette(for: plank.spec.material).baseTop
        spawnParticles(at: exitPoint, color: particleColor, count: 16)
        SoundManager.shared.playPlankCleared(comboIndex: fallenCount)
        HapticsManager.shared.plankCleared()
        fallenCount += 1

        if let targetHoleId = plank.spec.keyTargetHoleId,
           let targetHole = holes[targetHoleId],
           targetHole.isLocked {
            unlockHoleWithFlyingKey(from: exitPoint, targetHole: targetHole)
        }

        thawAllFrostedBolts()

        let remaining = planks.values.filter { !$0.isCleared }.count
        if remaining == 0 {
            victoryTriggered = true
            deselectBolt(animated: true)
            clearHintOverlay()
            activeMode = .normal
            statusMessage = nil

            let finalMoves = movesCount
            let finalBoosters = boostersUsed
            run(SKAction.sequence([
                SKAction.wait(forDuration: 0.35),
                SKAction.run { [weak self] in
                    SoundManager.shared.playLevelVictory()
                    HapticsManager.shared.levelVictory()
                    self?.onVictory?(finalMoves, finalBoosters)
                }
            ]))
        }
    }

    private func unlockHoleWithFlyingKey(from origin: CGPoint, targetHole: LiveHole) {
        targetHole.isLocked = false

        let keySprite = SKSpriteNode(
            texture: ZenTextureFactory.shared.brassKeyMedallionTexture(),
            size: CGSize(width: 28, height: 28)
        )
        keySprite.position = origin
        keySprite.zPosition = 300
        addChild(keySprite)

        let fly = SKAction.move(to: targetHole.position, duration: 0.42)
        fly.timingMode = .easeInEaseOut
        let spin = SKAction.rotate(byAngle: .pi * 2.0, duration: 0.42)

        keySprite.run(SKAction.sequence([
            SKAction.group([fly, spin]),
            SKAction.run { [weak self] in
                targetHole.lockNode.run(SKAction.sequence([
                    SKAction.group([
                        SKAction.scale(to: 1.4, duration: 0.16),
                        SKAction.fadeOut(withDuration: 0.18)
                    ]),
                    SKAction.hide()
                ]))
                self?.spawnParticles(
                    at: targetHole.position,
                    color: UIColor(red: 0.98, green: 0.82, blue: 0.36, alpha: 1),
                    count: 18
                )
                SoundManager.shared.playKeyUnlock()
                HapticsManager.shared.keyUnlock()
                self?.refreshOpenHoleHighlights()
            },
            SKAction.fadeOut(withDuration: 0.14),
            SKAction.removeFromParent()
        ]))
    }

    private func thawAllFrostedBolts() {
        var anyCracked = false
        var anyShattered = false

        for bolt in bolts.values where !bolt.isExtracted && bolt.frostCount > 0 {
            bolt.frostCount -= 1
            anyCracked = true
            let iceColor = UIColor(red: 0.72, green: 0.92, blue: 1.0, alpha: 1)

            if bolt.frostCount == 0 {
                anyShattered = true
                bolt.frostSprite.isHidden = true
                bolt.frostLabel.isHidden = true
                spawnParticles(at: bolt.container.position, color: iceColor, count: 16)
            } else {
                bolt.frostLabel.text = "\(bolt.frostCount)"
                spawnParticles(at: bolt.container.position, color: iceColor, count: 7)
                bolt.frostSprite.run(SKAction.sequence([
                    SKAction.scale(to: 1.18, duration: 0.08),
                    SKAction.scale(to: 1.0, duration: 0.10)
                ]))
            }
        }

        if anyCracked {
            SoundManager.shared.playFrostCrack(shattered: anyShattered)
            HapticsManager.shared.frostShatter()
        }
    }

    // MARK: - Physics Contact Audio & Haptics

    func didBegin(_ contact: SKPhysicsContact) {
        let impulse = contact.collisionImpulse
        guard impulse > 1.1 else { return }
        let intensity = min(1.0, Double(impulse / 16.0))

        let isMetal = isMetalBody(contact.bodyA) || isMetalBody(contact.bodyB)
        if isMetal {
            SoundManager.shared.playIronClank(intensity: intensity)
        } else {
            SoundManager.shared.playWoodClack(intensity: intensity)
        }
        if impulse > 3.5 {
            HapticsManager.shared.woodImpact(intensity: CGFloat(intensity))
        }
    }

    private func isMetalBody(_ body: SKPhysicsBody) -> Bool {
        guard let name = body.node?.name, name.hasPrefix("plank:") else { return false }
        let pid = String(name.dropFirst(6))
        return planks[pid]?.spec.material.isMetal ?? false
    }

    // MARK: - Snapshot & Undo

    private func pushSnapshot() {
        let pStates = blueprint.planks.compactMap { spec -> SceneSnapshot.PlankState? in
            guard let live = planks[spec.id] else { return nil }
            return SceneSnapshot.PlankState(
                id: spec.id,
                position: live.node.position,
                rotation: live.node.zRotation,
                isCleared: live.isCleared
            )
        }
        let bStates = boltOrder.compactMap { bid -> SceneSnapshot.BoltState? in
            guard let live = bolts[bid] else { return nil }
            return SceneSnapshot.BoltState(
                id: live.id,
                holeId: live.holeId,
                frostCount: live.frostCount,
                isExtracted: live.isExtracted
            )
        }
        let hStates = holeOrder.compactMap { hid -> SceneSnapshot.HoleState? in
            guard let live = holes[hid] else { return nil }
            return SceneSnapshot.HoleState(
                id: live.id,
                x: live.position.x,
                y: live.position.y,
                isLocked: live.isLocked,
                isDrilled: live.isDrilled
            )
        }
        let snap = SceneSnapshot(
            planks: pStates,
            bolts: bStates,
            holes: hStates,
            moves: movesCount,
            fallenCount: fallenCount,
            boostersUsed: boostersUsed
        )
        undoStack.append(snap)
        if undoStack.count > 25 {
            undoStack.removeFirst()
        }
    }

    private func restoreSnapshot(_ snap: SceneSnapshot) {
        physicsWorld.removeAllJoints()
        removeAllActions()
        removeAllChildren()

        holes.removeAll()
        holeOrder.removeAll()
        bolts.removeAll()
        boltOrder.removeAll()
        planks.removeAll()
        plankOrder.removeAll()

        movesCount = snap.moves
        fallenCount = snap.fallenCount
        selectedBoltId = nil
        victoryTriggered = false

        setupBoardAndWalls()

        for h in snap.holes {
            createHoleNode(id: h.id, at: CGPoint(x: h.x, y: h.y), isLocked: h.isLocked, isDrilled: h.isDrilled)
        }

        let specById = Dictionary(uniqueKeysWithValues: blueprint.planks.map { ($0.id, $0) })
        for (idx, ps) in snap.planks.enumerated() {
            guard let spec = specById[ps.id] else { continue }
            if !ps.isCleared {
                createPlankNode(spec: spec, slotIndex: idx, position: ps.position, rotation: ps.rotation)
            } else {
                let dummy = SKSpriteNode()
                let live = LivePlank(spec: spec, slotIndex: idx, node: dummy, keyBadgeNode: nil)
                live.isCleared = true
                planks[ps.id] = live
                plankOrder.append(ps.id)
            }
        }

        for (idx, bs) in snap.bolts.enumerated() {
            if !bs.isExtracted {
                createBoltNode(id: bs.id, slotIndex: idx, holeId: bs.holeId, frostCount: bs.frostCount)
            } else {
                let dummy = SKNode()
                dummy.isHidden = true
                let pegDummy = SKNode()
                let live = LiveBolt(
                    id: bs.id,
                    slotIndex: idx,
                    holeId: bs.holeId,
                    frostCount: bs.frostCount,
                    container: dummy,
                    headSprite: SKSpriteNode(),
                    frostSprite: SKSpriteNode(),
                    frostLabel: SKLabelNode(),
                    pegNode: pegDummy
                )
                live.isExtracted = true
                bolts[bs.id] = live
                boltOrder.append(bs.id)
            }
        }

        attachAllBoltPinJoints()
        rebuildAllCollisionMasks(forceRecompute: true)
        refreshOpenHoleHighlights()
    }

    // MARK: - Smart Hint Solver

    private func computeSmartHint() -> (boltId: String, holeId: String)? {
        let openHoles = holeOrder.compactMap { holes[$0] }.filter { isHoleAvailableForBolt($0) }
        guard !openHoles.isEmpty else { return nil }

        let movableBolts = boltOrder.compactMap { bolts[$0] }.filter { !$0.isExtracted && $0.frostCount == 0 }
        guard !movableBolts.isEmpty else { return nil }

        // Prefer parking holes high up or clear of alive planks so they don't obstruct falling beams!
        let sortedDestinations = openHoles.sorted { a, b in
            let aHits = planks.values.filter { !$0.isCleared && plankHasAlignedHole($0, atWorldPoint: a.position) }.count
            let bHits = planks.values.filter { !$0.isCleared && plankHasAlignedHole($0, atWorldPoint: b.position) }.count
            if aHits != bHits { return aHits < bHits }
            return a.position.y > b.position.y
        }
        guard let bestDest = sortedDestinations.first else { return nil }

        var bestBolt: LiveBolt?
        var bestScore = Int.min

        for bolt in movableBolts {
            var score = 0
            let touchedPlankIds = Set(bolt.joints.map { $0.plankId })
            if touchedPlankIds.isEmpty {
                // Moving a spare bolt that is blocking a freed resting plank!
                let pos = bolt.pegNode.position
                let blocksFreePlank = planks.values.contains { p in
                    !p.isCleared && remainingPinCount(forPlankId: p.spec.id) == 0 && distanceFromPlankOBB(p, toWorldPoint: pos) < 20.0
                }
                score = blocksFreePlank ? 750 : -50
            } else {
                for pid in touchedPlankIds {
                    guard let plank = planks[pid], !plank.isCleared else { continue }
                    let pins = remainingPinCount(forPlankId: pid)
                    if pins <= 1 {
                        score += (plank.spec.keyTargetHoleId != nil) ? 1000 : 500
                    } else if pins == 2 {
                        score += 120
                    } else {
                        score += 35
                    }
                    // Slight bonus for clearing lower bolts first so upper beams have a clear drop path!
                    if bolt.pegNode.position.y < 0 { score += 30 }
                }
            }
            if score > bestScore {
                bestScore = score
                bestBolt = bolt
            }
        }

        guard let chosen = bestBolt else { return nil }
        return (chosen.id, bestDest.id)
    }

    private func showHintVisual(boltId: String, targetHoleId: String) {
        clearHintOverlay()
        guard let bolt = bolts[boltId], let targetHole = holes[targetHoleId] else { return }

        let overlay = SKNode()
        overlay.zPosition = 290

        let srcPos = bolt.container.position
        let dstPos = targetHole.position

        for pos in [srcPos, dstPos] {
            let ring = SKShapeNode(circleOfRadius: 21)
            ring.position = pos
            ring.strokeColor = UIColor(red: 0.96, green: 0.76, blue: 0.25, alpha: 0.95)
            ring.lineWidth = 3.0
            ring.fillColor = UIColor(red: 0.96, green: 0.76, blue: 0.25, alpha: 0.15)
            ring.run(SKAction.repeatForever(SKAction.sequence([
                SKAction.scale(to: 1.16, duration: 0.5),
                SKAction.scale(to: 0.94, duration: 0.5)
            ])))
            overlay.addChild(ring)
        }

        let path = CGMutablePath()
        let mid = CGPoint(x: (srcPos.x + dstPos.x) / 2.0, y: max(srcPos.y, dstPos.y) + 34.0)
        path.move(to: srcPos)
        path.addQuadCurve(to: dstPos, control: mid)
        let dashed = path.copy(dashingWithPhase: 0, lengths: [6, 5])

        let line = SKShapeNode(path: dashed)
        line.strokeColor = UIColor(red: 0.96, green: 0.76, blue: 0.25, alpha: 0.92)
        line.lineWidth = 2.6
        line.lineCap = .round
        overlay.addChild(line)

        addChild(overlay)
        hintOverlayNode = overlay
    }

    private func clearHintOverlay() {
        hintOverlayNode?.removeFromParent()
        hintOverlayNode = nil
    }

    // MARK: - Highlights, Visual Feedback & Particles

    private func refreshOpenHoleHighlights() {
        let shouldShow = (selectedBoltId != nil) && (activeMode == .normal)
        for hole in holes.values {
            let available = shouldShow && isHoleAvailableForBolt(hole)
            hole.highlightRing.removeAllActions()
            if available {
                hole.highlightRing.alpha = 0.88
                hole.highlightRing.run(SKAction.repeatForever(SKAction.sequence([
                    SKAction.scale(to: 1.12, duration: 0.55),
                    SKAction.scale(to: 0.94, duration: 0.55)
                ])))
            } else {
                hole.highlightRing.alpha = 0
                hole.highlightRing.setScale(1.0)
            }
        }
    }

    private func refreshExtractHighlights() {
        let extracting = (activeMode == .extract)
        for bolt in bolts.values where !bolt.isExtracted {
            bolt.container.removeAction(forKey: "extractPulse")
            if extracting && bolt.frostCount == 0 {
                let pulse = SKAction.repeatForever(SKAction.sequence([
                    SKAction.scale(to: 1.13, duration: 0.35),
                    SKAction.scale(to: 0.95, duration: 0.35)
                ]))
                bolt.container.run(pulse, withKey: "extractPulse")
            } else {
                bolt.container.setScale(1.0)
            }
        }
    }

    private func shakeNode(_ node: SKNode) {
        let baseX = node.position.x
        node.run(SKAction.sequence([
            SKAction.moveTo(x: baseX - 4, duration: 0.04),
            SKAction.moveTo(x: baseX + 4, duration: 0.04),
            SKAction.moveTo(x: baseX - 3, duration: 0.04),
            SKAction.moveTo(x: baseX, duration: 0.04)
        ]))
    }

    private func pulseErrorRing(at pt: CGPoint) {
        let ring = SKShapeNode(circleOfRadius: 15)
        ring.position = pt
        ring.zPosition = 280
        ring.strokeColor = UIColor(red: 0.84, green: 0.26, blue: 0.20, alpha: 0.92)
        ring.fillColor = UIColor(red: 0.84, green: 0.26, blue: 0.20, alpha: 0.16)
        ring.lineWidth = 2.4
        addChild(ring)

        ring.run(SKAction.sequence([
            SKAction.group([
                SKAction.scale(to: 1.5, duration: 0.26),
                SKAction.fadeOut(withDuration: 0.26)
            ]),
            SKAction.removeFromParent()
        ]))
    }

    private func spawnParticles(at pt: CGPoint, color: UIColor, count: Int) {
        for i in 0..<count {
            let size = CGFloat(3.0 + Double(i % 4) * 1.4)
            let speck = SKShapeNode(rectOf: CGSize(width: size * 1.4, height: size), cornerRadius: 1.2)
            speck.fillColor = color
            speck.strokeColor = .clear
            speck.position = pt
            speck.zPosition = 270
            addChild(speck)

            let angle = (CGFloat(i) / CGFloat(count)) * .pi * 2.0 + CGFloat.random(in: -0.25...0.25)
            let dist = CGFloat.random(in: 22...52)
            let dx = cos(angle) * dist
            let dy = sin(angle) * dist - 14.0
            let dur = TimeInterval.random(in: 0.28...0.48)

            speck.run(SKAction.sequence([
                SKAction.group([
                    SKAction.moveBy(x: dx, y: dy, duration: dur),
                    SKAction.rotate(byAngle: CGFloat.random(in: -3.5...3.5), duration: dur),
                    SKAction.fadeOut(withDuration: dur),
                    SKAction.scale(to: 0.25, duration: dur)
                ]),
                SKAction.removeFromParent()
            ]))
        }
    }

    // MARK: - Hit Testing Helpers

    private func nearestBolt(to pt: CGPoint, maxDist: CGFloat) -> LiveBolt? {
        var best: LiveBolt?
        var bestDist = maxDist
        for bid in boltOrder {
            guard let bolt = bolts[bid], !bolt.isExtracted else { continue }
            let d = hypot(bolt.container.position.x - pt.x, bolt.container.position.y - pt.y)
            if d < bestDist {
                bestDist = d
                best = bolt
            }
        }
        return best
    }

    private func nearestHole(to pt: CGPoint, maxDist: CGFloat) -> LiveHole? {
        var best: LiveHole?
        var bestDist = maxDist
        for hid in holeOrder {
            guard let hole = holes[hid] else { continue }
            let d = hypot(hole.position.x - pt.x, hole.position.y - pt.y)
            if d < bestDist {
                bestDist = d
                best = hole
            }
        }
        return best
    }

    private func detectDeadlock() -> Bool {
        guard !victoryTriggered else { return false }
        let alivePlanks = planks.values.filter { !$0.isCleared }
        guard !alivePlanks.isEmpty else { return false }
        // If any plank has 0 pins and is currently moving/falling, wait before declaring deadlock
        for p in alivePlanks {
            if let body = p.node.physicsBody,
               hypot(body.velocity.dx, body.velocity.dy) > 18.0 || abs(body.angularVelocity) > 0.12 {
                return false
            }
        }
        let openExists = holes.values.contains { isHoleAvailableForBolt($0) }
        let movableBoltExists = bolts.values.contains { !$0.isExtracted && $0.frostCount == 0 }
        return !openExists || !movableBoltExists
    }

    private func emitHUD() {
        let remaining = planks.values.filter { !$0.isCleared }.count
        let deadlocked = detectDeadlock()
        let banner = statusMessage ?? (deadlocked ? "Deadlock — No legal moves left. Try Undo, Drill, Extract, or Restart." : nil)
        let state = GameHUDState(
            moves: movesCount,
            remainingPlanks: remaining,
            totalPlanks: blueprint.planks.count,
            canUndo: !undoStack.isEmpty,
            activeMode: activeMode,
            statusBanner: banner,
            hasMovedOnce: hasMovedOnce,
            boostersUsed: boostersUsed,
            isWon: victoryTriggered,
            isDeadlocked: deadlocked
        )
        DispatchQueue.main.async { [weak self] in
            self?.onHUDChanged?(state)
        }
    }
}
