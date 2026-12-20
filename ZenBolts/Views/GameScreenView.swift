import SwiftUI
import Combine

/// Holds the active SpriteKit scene across SwiftUI view re-renders and iPad rotations.
@MainActor
final class GameSceneController: ObservableObject {
    @Published var blueprint: LevelBlueprint
    @Published var hud = GameHUDState()
    @Published var elapsedSeconds: Int = 0
    @Published var reward: ZenStore.CompletionReward? = nil

    let scene: ZenPhysicsScene
    private weak var store: ZenStore?

    init(blueprint: LevelBlueprint, theme: BoardTheme) {
        self.blueprint = blueprint
        self.scene = ZenPhysicsScene(blueprint: blueprint, theme: theme)
        self.hud.totalPlanks = blueprint.planks.count
        self.hud.remainingPlanks = blueprint.planks.count
    }

    func bind(store: ZenStore) {
        self.store = store
        scene.onHUDChanged = { [weak self] newHUD in
            self?.hud = newHUD
        }
        scene.onConsumeBooster = { [weak store] tool in
            store?.consumeBooster(tool) ?? false
        }
        scene.onVictory = { [weak self] moves, boostersUsed in
            guard let self, let store = self.store else { return }
            self.reward = store.recordCompletion(
                blueprint: self.blueprint,
                moves: moves,
                seconds: self.elapsedSeconds,
                boostersUsed: boostersUsed
            )
        }
    }

    func load(blueprint newBlueprint: LevelBlueprint, theme: BoardTheme) {
        self.blueprint = newBlueprint
        self.elapsedSeconds = 0
        self.reward = nil
        self.hud = GameHUDState(
            moves: 0,
            remainingPlanks: newBlueprint.planks.count,
            totalPlanks: newBlueprint.planks.count
        )
        scene.loadLevel(newBlueprint, theme: theme)
    }

    func restart() {
        elapsedSeconds = 0
        reward = nil
        scene.restartLevel()
    }
}

struct GameScreenView: View {
    @EnvironmentObject private var store: ZenStore
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.horizontalSizeClass) private var hSizeClass

    @StateObject private var controller: GameSceneController
    let onExitHome: () -> Void
    let onOpenChapters: () -> Void

    @State private var showSettings = false
    @State private var showRefillSheet = false
    @State private var refillFocusTool: BoosterTool = .undo
    @State private var showRestartConfirm = false
    @State private var showHomeConfirm = false

    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @MainActor
    init(blueprint: LevelBlueprint, theme: BoardTheme, onExitHome: @escaping () -> Void, onOpenChapters: @escaping () -> Void) {
        _controller = StateObject(wrappedValue: GameSceneController(blueprint: blueprint, theme: theme))
        self.onExitHome = onExitHome
        self.onOpenChapters = onOpenChapters
    }

    private var isDark: Bool { store.selectedTheme == .midnightUrushi }
    private var primaryText: Color { isDark ? Color(red: 0.96, green: 0.93, blue: 0.87) : ZenPalette.sumiInk }
    private var secondaryText: Color { isDark ? Color(red: 0.76, green: 0.70, blue: 0.62) : ZenPalette.warmMuted }
    private var cardFill: Color { isDark ? Color(red: 0.21, green: 0.19, blue: 0.18) : ZenPalette.washiCard }
    private var cardBorder: Color { isDark ? ZenPalette.brassGold.opacity(0.28) : ZenPalette.hinokiBorder.opacity(0.45) }

    private var isSimulationPaused: Bool {
        scenePhase != .active || showSettings || showRefillSheet || showRestartConfirm || showHomeConfirm
    }

    var body: some View {
        GeometryReader { geo in
            let isLandscapePad = geo.size.width > geo.size.height && geo.size.width >= 700

            ZStack {
                ZenWashiBackground(theme: store.selectedTheme)

                if isLandscapePad {
                    landscapePadLayout(size: geo.size)
                } else {
                    portraitLayout(size: geo.size)
                }

                if let reward = controller.reward {
                    victoryOverlay(reward: reward)
                        .transition(.opacity.combined(with: .scale(scale: 0.94)))
                }
            }
            .animation(.easeOut(duration: 0.24), value: controller.reward != nil)
        }
        .onAppear {
            controller.bind(store: store)
            SoundManager.shared.setSceneActive(true)
        }
        .onChange(of: store.selectedTheme) { newTheme in
            controller.scene.updateTheme(newTheme)
        }
        .onChange(of: scenePhase) { newPhase in
            SoundManager.shared.setSceneActive(newPhase == .active)
        }
        .onReceive(ticker) { _ in
            if !isSimulationPaused && !controller.hud.isWon {
                controller.elapsedSeconds += 1
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsSheetView()
                .environmentObject(store)
        }
        .sheet(isPresented: $showRefillSheet) {
            boosterRefillSheet
        }
        .alert("Restart Level?", isPresented: $showRestartConfirm) {
            Button("Cancel", role: .cancel) {}
            Button("Restart", role: .destructive) {
                SoundManager.shared.playUnscrew()
                controller.restart()
            }
        } message: {
            Text("Reset all planks and bolts back to their starting positions?")
        }
        .alert("Leave Current Puzzle?", isPresented: $showHomeConfirm) {
            Button("Keep Playing", role: .cancel) {}
            Button("Return Home", role: .destructive) {
                onExitHome()
            }
        } message: {
            Text("Your current moves on this board will not be saved.")
        }
    }

    // MARK: - Portrait Layout (iPhone & iPad Portrait)

    private func portraitLayout(size: CGSize) -> some View {
        let horizontalPad: CGFloat = hSizeClass == .regular ? 32 : 16

        return VStack(spacing: hSizeClass == .regular ? 14 : 10) {
            portraitTopBar
                .padding(.horizontal, horizontalPad)
                .padding(.top, 8)

            // Compact level info + metrics bar
            portraitStatsStrip
                .padding(.horizontal, horizontalPad)

            // Status / Mode / Level 1 Coachmark banner
            statusBannerView
                .padding(.horizontal, horizontalPad)

            // Centered Hinoki Pegboard (exact 3:4 aspect ratio)
            BoardContainerView(scene: controller.scene, isPaused: isSimulationPaused)
                .aspectRatio(3.0 / 4.0, contentMode: .fit)
                .frame(maxWidth: hSizeClass == .regular ? 540 : .infinity)
                .shadow(color: Color.black.opacity(isDark ? 0.45 : 0.18), radius: 14, x: 0, y: 7)
                .padding(.horizontal, horizontalPad)
                .layoutPriority(1)

            // Lacquered 4-Booster Dock
            portraitBoosterDock
                .frame(maxWidth: hSizeClass == .regular ? 540 : .infinity)
                .padding(.horizontal, horizontalPad)
                .padding(.bottom, 12)
        }
    }

    // MARK: - Landscape Workbench Layout (iPad Landscape)

    private func landscapePadLayout(size: CGSize) -> some View {
        HStack(alignment: .center, spacing: 28) {
            // Left/Center: Generous full-height Hinoki Pegboard
            BoardContainerView(scene: controller.scene, isPaused: isSimulationPaused)
                .aspectRatio(3.0 / 4.0, contentMode: .fit)
                .frame(maxHeight: size.height - 32)
                .shadow(color: Color.black.opacity(isDark ? 0.45 : 0.20), radius: 16, x: 0, y: 8)

            // Right: Artisan Workbench Inspector Panel
            VStack(spacing: 16) {
                // Navigation & utility row
                HStack(spacing: 10) {
                    iconCircleButton(systemName: "house.fill", label: "Home") {
                        requestExitHome()
                    }
                    iconCircleButton(systemName: "arrow.counterclockwise", label: "Restart") {
                        requestRestart()
                    }
                    Spacer()
                    coinPill
                    iconCircleButton(systemName: "slider.horizontal.3", label: "Settings") {
                        showSettings = true
                    }
                }

                // Level Identity Card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text(levelBadgeTitle)
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Capsule().fill(controller.blueprint.isDaily ? ZenPalette.matchaSage : ZenPalette.urushiRed))
                        Spacer()
                        mechanicBadgesRow
                    }

                    Text(controller.blueprint.title)
                        .font(.system(size: 24, weight: .bold, design: .serif))
                        .foregroundColor(primaryText)

                    Text(controller.blueprint.subtitle)
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundColor(secondaryText)
                        .fixedSize(horizontal: false, vertical: true)

                    Divider().overlay(cardBorder)

                    HStack(spacing: 0) {
                        metricColumn(title: "Planks", value: "\(controller.hud.remainingPlanks)/\(controller.hud.totalPlanks)")
                        Spacer()
                        metricColumn(title: "Moves", value: "\(controller.hud.moves)")
                        Spacer()
                        metricColumn(title: "Time", value: formattedTime(controller.elapsedSeconds))
                    }
                }
                .padding(18)
                .background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(cardFill))
                .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(cardBorder, lineWidth: 1))

                // Active tool / tip banner
                statusBannerView

                // 2x2 Lacquered Booster Grid
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                    ForEach(BoosterTool.allCases) { tool in
                        boosterButton(tool, compact: false)
                    }
                }

                Spacer(minLength: 0)
            }
            .frame(width: min(330, max(280, size.width * 0.31)))
            .padding(.vertical, 20)
        }
        .padding(.horizontal, 28)
    }

    // MARK: - Top Bars & Strips

    private var portraitTopBar: some View {
        HStack(spacing: 10) {
            iconCircleButton(systemName: "house.fill", label: "Home") {
                requestExitHome()
            }

            VStack(spacing: 1) {
                Text(levelBadgeTitle)
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundColor(controller.blueprint.isDaily ? ZenPalette.matchaSage : ZenPalette.urushiRed)
                    .textCase(.uppercase)
                Text(controller.blueprint.title)
                    .font(.system(size: 17, weight: .bold, design: .serif))
                    .foregroundColor(primaryText)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)

            iconCircleButton(systemName: "arrow.counterclockwise", label: "Restart") {
                requestRestart()
            }

            iconCircleButton(systemName: "slider.horizontal.3", label: "Settings") {
                showSettings = true
            }
        }
    }

    private var portraitStatsStrip: some View {
        HStack(spacing: 10) {
            compactPill(icon: "rectangle.stack.fill", tint: ZenPalette.walnutDark, text: "\(controller.hud.remainingPlanks)/\(controller.hud.totalPlanks)")
            compactPill(icon: "arrow.triangle.turn.up.right.diamond.fill", tint: ZenPalette.aizomeIndigo, text: "\(controller.hud.moves)")
            compactPill(icon: "clock.fill", tint: ZenPalette.matchaSage, text: formattedTime(controller.elapsedSeconds))
            Spacer(minLength: 0)
            coinPill
        }
    }

    private var coinPill: some View {
        Button {
            refillFocusTool = .drill
            showRefillSheet = true
        } label: {
            HStack(spacing: 5) {
                Image(systemName: "circle.inset.filled")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(ZenPalette.brassGold)
                Text("\(store.zenCoins)")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(primaryText)
                    .lineLimit(1)
                    .fixedSize()
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Capsule().fill(cardFill))
            .overlay(Capsule().stroke(cardBorder, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private func compactPill(icon: String, tint: Color, text: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(isDark ? ZenPalette.brassLight : tint)
            Text(text)
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundColor(primaryText)
                .monospacedDigit()
                .lineLimit(1)
                .fixedSize()
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Capsule().fill(cardFill))
        .overlay(Capsule().stroke(cardBorder, lineWidth: 1))
    }

    private func metricColumn(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundColor(secondaryText)
            Text(value)
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(primaryText)
                .monospacedDigit()
        }
    }

    private var mechanicBadgesRow: some View {
        HStack(spacing: 6) {
            if controller.blueprint.hasKeys {
                Image(systemName: "key.fill")
                    .font(.system(size: 12))
                    .foregroundColor(ZenPalette.brassGold)
            }
            if controller.blueprint.hasIron {
                Image(systemName: "shield.fill")
                    .font(.system(size: 12))
                    .foregroundColor(secondaryText)
            }
            if controller.blueprint.hasFrost {
                Image(systemName: "snowflake")
                    .font(.system(size: 12))
                    .foregroundColor(ZenPalette.frostBlue)
            }
        }
    }

    @ViewBuilder
    private var statusBannerView: some View {
        let activeMode = controller.hud.activeMode
        let text: String? = {
            if let msg = controller.hud.statusBanner { return msg }
            if controller.blueprint.number == 1 && !controller.hud.hasMovedOnce {
                return "Tap a brass bolt to unscrew it, then tap an open wooden socket."
            }
            if controller.blueprint.number == 10 && !controller.hud.hasMovedOnce {
                return "Release the top key-inlaid beam to unlock the sealed brass socket."
            }
            if controller.blueprint.number == 28 && !controller.hud.hasMovedOnce {
                return "Drop any beam to shatter the frost sealing the frozen center bolt."
            }
            return nil
        }()

        if let bannerText = text {
            let isAlert = (activeMode != .normal) || controller.hud.isDeadlocked
            HStack(spacing: 10) {
                Image(systemName: controller.hud.isDeadlocked ? "exclamationmark.triangle.fill" : (activeMode == .normal ? "hand.point.up.left.fill" : (activeMode == .drill ? "circle.dotted.and.circle" : "wrench.and.screwdriver")))
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(isAlert ? .white : ZenPalette.brassGold)

                Text(bannerText)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(isAlert ? .white : primaryText)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

                Spacer(minLength: 4)

                if activeMode != .normal {
                    Button("Cancel") {
                        controller.scene.setInteractionMode(.normal)
                    }
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Capsule().fill(Color.black.opacity(0.25)))
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 9)
            .background(
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .fill(isAlert ? (controller.hud.isDeadlocked ? Color(red: 0.58, green: 0.14, blue: 0.12) : ZenPalette.urushiRed) : cardFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .stroke(isAlert ? Color.clear : ZenPalette.brassGold.opacity(0.45), lineWidth: 1)
            )
        }
    }

    // MARK: - Booster Dock

    private var portraitBoosterDock: some View {
        HStack(spacing: 10) {
            ForEach(BoosterTool.allCases) { tool in
                boosterButton(tool, compact: true)
            }
        }
    }

    private func boosterButton(_ tool: BoosterTool, compact: Bool) -> some View {
        let count = store.count(for: tool)
        let isArmed = (tool == .drill && controller.hud.activeMode == .drill)
            || (tool == .extract && controller.hud.activeMode == .extract)
        let isDisabledUndo = (tool == .undo && !controller.hud.canUndo && count > 0)

        return Button {
            handleBoosterTap(tool)
        } label: {
            VStack(spacing: compact ? 5 : 7) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: tool.systemImage)
                        .font(.system(size: compact ? 18 : 20, weight: .semibold))
                        .foregroundColor(isArmed ? .white : (isDisabledUndo ? secondaryText.opacity(0.45) : primaryText))
                        .frame(width: compact ? 38 : 44, height: compact ? 34 : 38)

                    // Count or "+" badge
                    Text(count > 0 ? "\(count)" : "+")
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(
                            Capsule().fill(count > 0 ? (isArmed ? Color.black.opacity(0.4) : ZenPalette.urushiRed) : ZenPalette.brassGold)
                        )
                        .offset(x: 9, y: -4)
                }

                Text(tool.title)
                    .font(.system(size: compact ? 11 : 12, weight: .bold, design: .rounded))
                    .foregroundColor(isArmed ? .white : (isDisabledUndo ? secondaryText.opacity(0.45) : primaryText))
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, compact ? 10 : 13)
            .background(
                RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .fill(isArmed ? ZenPalette.urushiRed : cardFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .stroke(isArmed ? ZenPalette.brassLight : cardBorder, lineWidth: isArmed ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
        .opacity(isDisabledUndo ? 0.65 : 1.0)
    }

    private func handleBoosterTap(_ tool: BoosterTool) {
        let count = store.count(for: tool)
        if count <= 0 {
            refillFocusTool = tool
            showRefillSheet = true
            return
        }

        switch tool {
        case .undo:
            if !controller.hud.canUndo {
                SoundManager.shared.playBlockedThud()
                HapticsManager.shared.blockedTap()
                return
            }
            _ = controller.scene.performUndo()
        case .drill:
            SoundManager.shared.playSoftChime()
            controller.scene.setInteractionMode(.drill)
        case .extract:
            SoundManager.shared.playSoftChime()
            controller.scene.setInteractionMode(.extract)
        case .hint:
            _ = controller.scene.triggerHint()
        }
    }

    // MARK: - Victory Overlay

    private func victoryOverlay(reward: ZenStore.CompletionReward) -> some View {
        let isCampaignEnd = !controller.blueprint.isDaily && controller.blueprint.number >= LevelCatalog.campaign.count

        return ZStack {
            Color.black.opacity(0.48)
                .ignoresSafeArea()

            VStack(spacing: 18) {
                // Japanese Hanko seal header
                Text("CLEARED")
                    .font(.system(size: 13, weight: .black, design: .serif))
                    .tracking(3.0)
                    .foregroundColor(ZenPalette.urushiRed)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 5)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .stroke(ZenPalette.urushiRed, lineWidth: 2)
                    )

                VStack(spacing: 4) {
                    Text(controller.blueprint.title)
                        .font(.system(size: 26, weight: .bold, design: .serif))
                        .foregroundColor(primaryText)
                    Text(controller.blueprint.isDaily ? "Daily Zen Completed" : "Level \(controller.blueprint.number) Complete")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(secondaryText)
                }

                // 3-Star display
                HStack(spacing: 12) {
                    ForEach(1...3, id: \.self) { idx in
                        Image(systemName: idx <= reward.stars ? "star.fill" : "star")
                            .font(.system(size: idx == 2 ? 40 : 32))
                            .foregroundColor(idx <= reward.stars ? ZenPalette.brassGold : secondaryText.opacity(0.3))
                            .offset(y: idx == 2 ? -6 : 0)
                    }
                }
                .padding(.vertical, 4)

                // Stats strip
                HStack(spacing: 18) {
                    victoryStat(label: "Moves", value: "\(controller.hud.moves)")
                    victoryStat(label: "Time", value: formattedTime(controller.elapsedSeconds))
                    victoryStat(label: "Coins", value: "+\(reward.coinsEarned)")
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(isDark ? Color.white.opacity(0.06) : ZenPalette.washiElevated))

                // Action buttons
                VStack(spacing: 10) {
                    if !controller.blueprint.isDaily && !isCampaignEnd {
                        Button {
                            SoundManager.shared.playUnscrew()
                            HapticsManager.shared.boltLift()
                            let nextBP = LevelCatalog.level(number: controller.blueprint.number + 1)
                            controller.load(blueprint: nextBP, theme: store.selectedTheme)
                        } label: {
                            HStack(spacing: 8) {
                                Text("Next Level")
                                    .font(.system(size: 17, weight: .bold, design: .rounded))
                                Image(systemName: "arrow.right")
                                    .font(.system(size: 15, weight: .bold))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                        }
                        .buttonStyle(ZenPrimaryButtonStyle(fill: ZenPalette.urushiRed))
                    } else {
                        Button {
                            SoundManager.shared.playSoftChime()
                            onOpenChapters()
                        } label: {
                            Text(isCampaignEnd ? "All 54 Levels Mastered · Chapters" : "Explore Chapters")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                        }
                        .buttonStyle(ZenPrimaryButtonStyle(fill: ZenPalette.matchaSage))
                    }

                    HStack(spacing: 12) {
                        Button {
                            SoundManager.shared.playUnscrew()
                            controller.restart()
                        } label: {
                            Label("Replay", systemImage: "arrow.counterclockwise")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundColor(primaryText)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(cardFill))
                                .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(cardBorder, lineWidth: 1))
                        }
                        .buttonStyle(.plain)

                        Button {
                            SoundManager.shared.playSoftChime()
                            onExitHome()
                        } label: {
                            Label("Home", systemImage: "house")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundColor(primaryText)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(cardFill))
                                .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(cardBorder, lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(24)
            .frame(maxWidth: 360)
            .background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(cardFill))
            .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(ZenPalette.brassGold.opacity(0.5), lineWidth: 1.5))
            .shadow(color: Color.black.opacity(0.32), radius: 24, x: 0, y: 12)
            .padding(.horizontal, 24)
        }
    }

    private func victoryStat(label: String, value: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundColor(primaryText)
                .monospacedDigit()
            Text(label)
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundColor(secondaryText)
        }
        .frame(minWidth: 68)
    }

    // MARK: - Coin Booster Refill Sheet (100% Earned Gameplay Coins)

    private var boosterRefillSheet: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Label("Your Zen Coins", systemImage: "circle.inset.filled")
                            .font(.headline)
                            .foregroundColor(ZenPalette.brassGold)
                        Spacer()
                        Text("\(store.zenCoins)")
                            .font(.title3.bold())
                            .monospacedDigit()
                    }
                } footer: {
                    Text("Earn Zen Coins automatically whenever you clear campaign levels or Daily Zen puzzles.")
                }

                Section("Workshop Tools") {
                    ForEach(BoosterTool.allCases) { tool in
                        HStack(spacing: 12) {
                            Image(systemName: tool.systemImage)
                                .font(.title3)
                                .foregroundColor(ZenPalette.urushiRed)
                                .frame(width: 34)

                            VStack(alignment: .leading, spacing: 2) {
                                HStack {
                                    Text(tool.title)
                                        .font(.headline)
                                    Text("(\(store.count(for: tool)) owned)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Text(tool.shortHelp)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Button {
                                _ = store.buyBoosterWithCoins(tool)
                            } label: {
                                Text("\(tool.coinCost) coins")
                                    .font(.caption.bold())
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Capsule().fill(store.zenCoins >= tool.coinCost ? ZenPalette.urushiRed : Color.gray.opacity(0.4)))
                            }
                            .buttonStyle(.plain)
                            .disabled(store.zenCoins < tool.coinCost)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Workshop Tools")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { showRefillSheet = false }
                        .fontWeight(.semibold)
                }
            }
        }
    }

    // MARK: - Helpers

    private func iconCircleButton(systemName: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(primaryText)
                .frame(width: 40, height: 40)
                .background(Circle().fill(cardFill))
                .overlay(Circle().stroke(cardBorder, lineWidth: 1))
        }
        .accessibilityLabel(label)
    }

    private func requestRestart() {
        if controller.hud.moves > 0 && !controller.hud.isWon {
            showRestartConfirm = true
        } else {
            SoundManager.shared.playUnscrew()
            controller.restart()
        }
    }

    private func requestExitHome() {
        if controller.hud.moves > 0 && !controller.hud.isWon {
            showHomeConfirm = true
        } else {
            SoundManager.shared.playSoftChime()
            onExitHome()
        }
    }

    private var levelBadgeTitle: String {
        if controller.blueprint.isDaily {
            return "Daily Zen"
        }
        if let badge = controller.blueprint.difficultyBadge {
            return "Level \(controller.blueprint.number) · \(badge)"
        }
        return "Level \(controller.blueprint.number)"
    }

    private func formattedTime(_ secs: Int) -> String {
        let m = secs / 60
        let s = secs % 60
        return String(format: "%d:%02d", m, s)
    }
}
