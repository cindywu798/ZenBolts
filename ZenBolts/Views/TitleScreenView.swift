import SwiftUI

struct TitleScreenView: View {
    @EnvironmentObject private var store: ZenStore
    @Environment(\.horizontalSizeClass) private var hSizeClass

    let onPlayLevel: (LevelBlueprint) -> Void
    let onOpenChapters: () -> Void
    let onOpenAtelier: () -> Void
    let onOpenSettings: () -> Void

    @State private var emblemAngle: Double = 0

    private var isDark: Bool { store.selectedTheme == .midnightUrushi }
    private var primaryText: Color { isDark ? Color(red: 0.96, green: 0.93, blue: 0.87) : ZenPalette.sumiInk }
    private var secondaryText: Color { isDark ? Color(red: 0.76, green: 0.70, blue: 0.62) : ZenPalette.warmMuted }
    private var cardFill: Color { isDark ? Color(red: 0.21, green: 0.19, blue: 0.18) : ZenPalette.washiCard }
    private var cardBorder: Color { isDark ? ZenPalette.brassGold.opacity(0.28) : ZenPalette.hinokiBorder.opacity(0.45) }

    var body: some View {
        GeometryReader { geo in
            let isLandscapePad = geo.size.width > geo.size.height && geo.size.width >= 740

            ZStack {
                ZenWashiBackground(theme: store.selectedTheme)

                VStack(spacing: 0) {
                    topBar
                        .padding(.horizontal, hSizeClass == .regular ? 36 : 20)
                        .padding(.top, 12)

                    if isLandscapePad {
                        Spacer(minLength: 12)
                        HStack(alignment: .center, spacing: 44) {
                            heroEmblem
                                .frame(maxWidth: 360)
                            actionColumn
                                .frame(maxWidth: 420)
                        }
                        .padding(.horizontal, 40)
                        Spacer(minLength: 16)
                    } else {
                        ScrollView(.vertical, showsIndicators: false) {
                            VStack(spacing: hSizeClass == .regular ? 30 : 22) {
                                Spacer(minLength: hSizeClass == .regular ? 24 : 10)
                                heroEmblem
                                actionColumn
                                    .frame(maxWidth: hSizeClass == .regular ? 500 : .infinity)
                                Spacer(minLength: 24)
                            }
                            .padding(.horizontal, hSizeClass == .regular ? 40 : 22)
                            .frame(minHeight: geo.size.height - 76)
                        }
                    }
                }
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 28).repeatForever(autoreverses: false)) {
                emblemAngle = 360
            }
        }
    }

    private var topBar: some View {
        HStack(spacing: 10) {
            statPill(icon: "star.fill", color: ZenPalette.brassGold, text: "\(store.totalStars)/\(store.maxStars)")
            statPill(icon: "circle.inset.filled", color: ZenPalette.urushiRed, text: "\(store.zenCoins)")
            Spacer()
            Button {
                SoundManager.shared.playSoftChime()
                onOpenSettings()
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(primaryText)
                    .frame(width: 42, height: 42)
                    .background(Circle().fill(cardFill))
                    .overlay(Circle().stroke(cardBorder, lineWidth: 1))
            }
            .accessibilityLabel("Settings")
        }
    }

    private func statPill(icon: String, color: Color, text: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(color)
            Text(text)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(primaryText)
                .lineLimit(1)
                .fixedSize()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Capsule().fill(cardFill))
        .overlay(Capsule().stroke(cardBorder, lineWidth: 1))
    }

    private var heroEmblem: some View {
        VStack(spacing: 18) {
            // Tactile Japanese Hinoki & Urushi joinery emblem
            ZStack {
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: isDark
                                ? [Color(red: 0.25, green: 0.22, blue: 0.20), Color(red: 0.16, green: 0.14, blue: 0.13)]
                                : [Color(red: 0.90, green: 0.80, blue: 0.65), Color(red: 0.81, green: 0.68, blue: 0.50)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 148, height: 148)
                    .overlay(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .stroke(ZenPalette.walnutDark.opacity(0.65), lineWidth: 4)
                    )
                    .shadow(color: Color.black.opacity(0.18), radius: 14, x: 0, y: 8)

                // Crossed wooden beams
                RoundedRectangle(cornerRadius: 11, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.82, green: 0.58, blue: 0.38), Color(red: 0.67, green: 0.42, blue: 0.24)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 108, height: 28)
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(ZenPalette.walnutDark.opacity(0.75), lineWidth: 1.5))
                    .rotationEffect(.degrees(-24))
                    .shadow(color: Color.black.opacity(0.22), radius: 4, x: 0, y: 3)

                RoundedRectangle(cornerRadius: 11, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.80, green: 0.30, blue: 0.22), Color(red: 0.60, green: 0.18, blue: 0.13)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 108, height: 28)
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(Color(red: 0.36, green: 0.09, blue: 0.07), lineWidth: 1.5))
                    .rotationEffect(.degrees(32))
                    .shadow(color: Color.black.opacity(0.24), radius: 4, x: 0, y: 3)

                // Slowly rotating center brass bolt
                BrassBoltIconView(size: 36)
                    .rotationEffect(.degrees(emblemAngle))
            }

            VStack(spacing: 6) {
                Text("ZENBOLTS")
                    .font(.system(size: 34, weight: .bold, design: .serif))
                    .tracking(3.5)
                    .foregroundColor(primaryText)

                Text("HINOKI WOOD & LACQUER PHYSICS PUZZLE")
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .tracking(1.6)
                    .foregroundColor(secondaryText)
                    .multilineTextAlignment(.center)
            }
        }
    }

    private var actionColumn: some View {
        let nextLevel = LevelCatalog.level(number: store.highestUnlockedLevel)
        let nightmareLevel = LevelCatalog.level(number: store.nextNightmareLevel)
        let dailyLevel = LevelCatalog.dailyLevel()

        return VStack(spacing: 12) {
            // Primary Play Button
            Button {
                SoundManager.shared.playUnscrew()
                HapticsManager.shared.boltLift()
                onPlayLevel(nextLevel)
            } label: {
                HStack(spacing: 14) {
                    BrassBoltIconView(size: 30)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(store.clearedLevelCount == 0 ? "Play Level 1" : "Continue · Level \(nextLevel.number)")
                            .font(.system(size: 19, weight: .bold, design: .rounded))
                        Text(nextLevel.title)
                            .font(.system(size: 13, weight: .medium, design: .rounded))
                            .opacity(0.88)
                    }
                    Spacer()
                    Image(systemName: "arrow.right")
                        .font(.system(size: 18, weight: .bold))
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 15)
            }
            .buttonStyle(ZenPrimaryButtonStyle(fill: ZenPalette.urushiRed))

            // Nightmare Trial Quick-Entry Card (Chapters V & VI — Open Immediately!)
            Button {
                SoundManager.shared.playUnscrew()
                HapticsManager.shared.boltLift()
                onPlayLevel(nightmareLevel)
            } label: {
                HStack(spacing: 14) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color(red: 0.16, green: 0.13, blue: 0.12))
                            .frame(width: 44, height: 44)
                        Image(systemName: "flame.fill")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(red: 0.96, green: 0.42, blue: 0.25))
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 6) {
                            Text("Nightmare Trial")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundColor(primaryText)
                            Text("Lv. \(nightmareLevel.number)")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(Capsule().fill(Color(red: 0.62, green: 0.14, blue: 0.12)))
                        }
                        Text("\(nightmareLevel.title) · \(store.nightmareClearedCount)/18 Expert & Devil")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(secondaryText)
                            .lineLimit(1)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(secondaryText)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 13)
                .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(cardFill))
                .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(ZenPalette.urushiRed.opacity(0.45), lineWidth: 1.4))
            }
            .buttonStyle(.plain)

            // Daily Zen UTC Challenge Card
            Button {
                SoundManager.shared.playSoftChime()
                HapticsManager.shared.boltLift()
                onPlayLevel(dailyLevel)
            } label: {
                HStack(spacing: 14) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(ZenPalette.matchaSage.opacity(0.18))
                            .frame(width: 44, height: 44)
                        Image(systemName: store.isTodayDailyCompleted ? "checkmark.seal.fill" : "sun.horizon.fill")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(ZenPalette.matchaSage)
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 6) {
                            Text("Daily Zen")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundColor(primaryText)
                            if store.dailyStreak > 0 {
                                Text("\(store.dailyStreak)d streak")
                                    .font(.system(size: 11, weight: .bold, design: .rounded))
                                    .foregroundColor(ZenPalette.matchaSage)
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 2)
                                    .background(Capsule().fill(ZenPalette.matchaSage.opacity(0.15)))
                            }
                        }
                        Text(store.isTodayDailyCompleted ? "Completed · Replay \(store.todayDateKey)" : "Fresh handcrafted puzzle · \(store.todayDateKey)")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(secondaryText)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(secondaryText)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 13)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(cardFill)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(cardBorder, lineWidth: 1)
                )
            }
            .buttonStyle(.plain)

            // Secondary row: Chapters + Atelier & Field Guide
            HStack(spacing: 12) {
                secondaryCard(
                    icon: "square.grid.2x2.fill",
                    tint: ZenPalette.aizomeIndigo,
                    title: "Chapters",
                    subtitle: "\(store.clearedLevelCount)/\(store.totalLevels) Cleared",
                    action: {
                        SoundManager.shared.playSoftChime()
                        onOpenChapters()
                    }
                )
                secondaryCard(
                    icon: "paintpalette.fill",
                    tint: ZenPalette.brassGold,
                    title: "Atelier",
                    subtitle: store.selectedTheme.title,
                    action: {
                        SoundManager.shared.playSoftChime()
                        onOpenAtelier()
                    }
                )
            }
        }
    }

    private func secondaryCard(
        icon: String,
        tint: Color,
        title: String,
        subtitle: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(tint)
                    .frame(width: 36, height: 36)
                    .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(tint.opacity(0.15)))

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(primaryText)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(secondaryText)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(cardFill))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(cardBorder, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
