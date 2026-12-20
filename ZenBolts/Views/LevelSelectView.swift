import SwiftUI

struct LevelSelectView: View {
    @EnvironmentObject private var store: ZenStore
    @Environment(\.horizontalSizeClass) private var hSizeClass

    let onSelectLevel: (LevelBlueprint) -> Void
    let onBack: () -> Void

    @State private var selectedChapterId: Int = 1

    private var isDark: Bool { store.selectedTheme == .midnightUrushi }
    private var primaryText: Color { isDark ? Color(red: 0.96, green: 0.93, blue: 0.87) : ZenPalette.sumiInk }
    private var secondaryText: Color { isDark ? Color(red: 0.76, green: 0.70, blue: 0.62) : ZenPalette.warmMuted }
    private var cardFill: Color { isDark ? Color(red: 0.21, green: 0.19, blue: 0.18) : ZenPalette.washiCard }
    private var cardBorder: Color { isDark ? ZenPalette.brassGold.opacity(0.28) : ZenPalette.hinokiBorder.opacity(0.45) }

    private var activeChapter: ChapterInfo {
        ChapterInfo.all.first(where: { $0.id == selectedChapterId }) ?? ChapterInfo.all[0]
    }

    var body: some View {
        ZStack {
            ZenWashiBackground(theme: store.selectedTheme)

            VStack(spacing: 0) {
                headerBar
                    .padding(.horizontal, hSizeClass == .regular ? 36 : 18)
                    .padding(.top, 10)
                    .padding(.bottom, 12)

                // Chapter selector strip
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(ChapterInfo.all) { chapter in
                            chapterPill(chapter)
                        }
                    }
                    .padding(.horizontal, hSizeClass == .regular ? 36 : 18)
                }
                .padding(.bottom, 14)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 18) {
                        chapterBanner(activeChapter)

                        let columns = Array(
                            repeating: GridItem(.flexible(), spacing: 14),
                            count: hSizeClass == .regular ? 4 : 3
                        )
                        LazyVGrid(columns: columns, spacing: 14) {
                            ForEach(Array(activeChapter.levelRange), id: \.self) { num in
                                let bp = LevelCatalog.level(number: num)
                                levelCell(bp)
                            }
                        }
                    }
                    .padding(.horizontal, hSizeClass == .regular ? 36 : 18)
                    .padding(.bottom, 32)
                    .frame(maxWidth: 920)
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .onAppear {
            let currentChapter = LevelCatalog.level(number: store.highestUnlockedLevel).chapter
            selectedChapterId = currentChapter
        }
    }

    private var headerBar: some View {
        HStack {
            Button {
                SoundManager.shared.playSoftChime()
                onBack()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 15, weight: .bold))
                    Text("Home")
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                }
                .foregroundColor(primaryText)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .background(Capsule().fill(cardFill))
                .overlay(Capsule().stroke(cardBorder, lineWidth: 1))
            }

            Spacer()

            Text("Chapters")
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundColor(primaryText)

            Spacer()

            HStack(spacing: 5) {
                Image(systemName: "star.fill")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(ZenPalette.brassGold)
                Text("\(store.totalStars)/\(store.maxStars)")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(primaryText)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 9)
            .background(Capsule().fill(cardFill))
            .overlay(Capsule().stroke(cardBorder, lineWidth: 1))
        }
    }

    private func chapterPill(_ chapter: ChapterInfo) -> some View {
        let isSelected = chapter.id == selectedChapterId
        let activeFill = chapter.isMasterTier ? Color(red: 0.45, green: 0.10, blue: 0.10) : ZenPalette.urushiRed
        return Button {
            SoundManager.shared.playSoftChime()
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedChapterId = chapter.id
            }
        } label: {
            HStack(spacing: 7) {
                Text(chapter.roman)
                    .font(.system(size: 13, weight: .bold, design: .serif))
                    .frame(width: 24, height: 24)
                    .background(Circle().fill(isSelected ? Color.white.opacity(0.22) : (chapter.isMasterTier ? ZenPalette.urushiRed.opacity(0.18) : ZenPalette.brassGold.opacity(0.18))))
                if chapter.isMasterTier {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(isSelected ? Color(red: 1.0, green: 0.72, blue: 0.42) : ZenPalette.urushiRed)
                }
                Text(chapter.title)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .lineLimit(1)
            }
            .foregroundColor(isSelected ? .white : primaryText)
            .padding(.horizontal, 14)
            .padding(.vertical, 9)
            .background(Capsule().fill(isSelected ? activeFill : cardFill))
            .overlay(Capsule().stroke(isSelected ? Color.clear : (chapter.isMasterTier ? ZenPalette.urushiRed.opacity(0.42) : cardBorder), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private func chapterBanner(_ chapter: ChapterInfo) -> some View {
        let earned = store.starsForChapter(chapter)
        return HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 8) {
                    Text("Chapter \(chapter.roman)")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(ZenPalette.urushiRed)
                    Text(chapter.mechanicBadge)
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(chapter.isMasterTier ? .white : ZenPalette.aizomeIndigo)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(chapter.isMasterTier ? Color(red: 0.62, green: 0.14, blue: 0.12) : ZenPalette.aizomeIndigo.opacity(0.14)))
                }
                Text(chapter.title)
                    .font(.system(size: 22, weight: .bold, design: .serif))
                    .foregroundColor(primaryText)
                Text(chapter.subtitle)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(secondaryText)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(ZenPalette.brassGold)
                    Text("\(earned)/27")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(primaryText)
                }
                Text("Stars")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(secondaryText)
            }
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(cardFill))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(chapter.isMasterTier ? ZenPalette.urushiRed.opacity(0.45) : cardBorder, lineWidth: chapter.isMasterTier ? 1.5 : 1))
    }

    private func levelCell(_ bp: LevelBlueprint) -> some View {
        let unlocked = store.isLevelUnlocked(bp.number)
        let record = store.records[bp.number]
        let isNext = (bp.number == store.highestUnlockedLevel)
            || (bp.number == store.highestMasterLevel)
            || (bp.number == store.highestAbyssLevel)

        return Button {
            guard unlocked else {
                SoundManager.shared.playBlockedThud()
                HapticsManager.shared.blockedTap()
                return
            }
            SoundManager.shared.playUnscrew()
            HapticsManager.shared.boltLift()
            onSelectLevel(bp)
        } label: {
            VStack(spacing: 8) {
                HStack {
                    Text("\(bp.number)")
                        .font(.system(size: 20, weight: .bold, design: .serif))
                        .foregroundColor(unlocked ? primaryText : secondaryText.opacity(0.6))
                    Spacer()
                    if !unlocked {
                        Image(systemName: "lock.fill")
                            .font(.system(size: 12))
                            .foregroundColor(secondaryText.opacity(0.6))
                    } else if isNext && record == nil {
                        Circle()
                            .fill(ZenPalette.urushiRed)
                            .frame(width: 8, height: 8)
                    }
                }

                Text(bp.title)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(unlocked ? primaryText : secondaryText.opacity(0.55))
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, minHeight: 30, alignment: .topLeading)

                // Star strip + mechanic pips
                HStack(spacing: 3) {
                    ForEach(1...3, id: \.self) { starIdx in
                        Image(systemName: (record?.stars ?? 0) >= starIdx ? "star.fill" : "star")
                            .font(.system(size: 11))
                            .foregroundColor((record?.stars ?? 0) >= starIdx ? ZenPalette.brassGold : secondaryText.opacity(0.32))
                    }
                    Spacer()
                    if bp.hasKeys {
                        Image(systemName: "key.fill")
                            .font(.system(size: 9))
                            .foregroundColor(ZenPalette.brassGold)
                    }
                    if bp.hasIron {
                        Image(systemName: "shield.fill")
                            .font(.system(size: 9))
                            .foregroundColor(secondaryText)
                    }
                    if bp.hasFrost {
                        Image(systemName: "snowflake")
                            .font(.system(size: 9))
                            .foregroundColor(ZenPalette.frostBlue)
                    }
                }
            }
            .padding(13)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(unlocked ? cardFill : cardFill.opacity(0.55))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(isNext ? ZenPalette.urushiRed.opacity(0.75) : cardBorder, lineWidth: isNext ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
    }
}
