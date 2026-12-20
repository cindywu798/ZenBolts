import SwiftUI

struct WorkshopThemesView: View {
    @EnvironmentObject private var store: ZenStore
    @Environment(\.horizontalSizeClass) private var hSizeClass

    let onBack: () -> Void

    private var isDark: Bool { store.selectedTheme == .midnightUrushi }
    private var primaryText: Color { isDark ? Color(red: 0.96, green: 0.93, blue: 0.87) : ZenPalette.sumiInk }
    private var secondaryText: Color { isDark ? Color(red: 0.76, green: 0.70, blue: 0.62) : ZenPalette.warmMuted }
    private var cardFill: Color { isDark ? Color(red: 0.21, green: 0.19, blue: 0.18) : ZenPalette.washiCard }
    private var cardBorder: Color { isDark ? ZenPalette.brassGold.opacity(0.28) : ZenPalette.hinokiBorder.opacity(0.45) }

    var body: some View {
        ZStack {
            ZenWashiBackground(theme: store.selectedTheme)

            VStack(spacing: 0) {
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
                    Text("Atelier & Guide")
                        .font(.system(size: 20, weight: .bold, design: .serif))
                        .foregroundColor(primaryText)
                    Spacer()
                    HStack(spacing: 5) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 13))
                            .foregroundColor(ZenPalette.brassGold)
                        Text("\(store.totalStars)")
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .foregroundColor(primaryText)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .background(Capsule().fill(cardFill))
                    .overlay(Capsule().stroke(cardBorder, lineWidth: 1))
                }
                .padding(.horizontal, hSizeClass == .regular ? 36 : 18)
                .padding(.top, 10)
                .padding(.bottom, 14)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        sectionHeader("Workshop Boards", detail: "Earn stars to unlock new wood & lacquer benches.")

                        let themeColumns = Array(
                            repeating: GridItem(.flexible(), spacing: 14),
                            count: hSizeClass == .regular ? 3 : 1
                        )
                        LazyVGrid(columns: themeColumns, spacing: 14) {
                            ForEach(BoardTheme.allCases) { theme in
                                themeCard(theme)
                            }
                        }

                        sectionHeader("Joinery Field Guide", detail: "How each craft element responds to gravity and unscrewing.")

                        let guideColumns = Array(
                            repeating: GridItem(.flexible(), spacing: 14),
                            count: hSizeClass == .regular ? 2 : 1
                        )
                        LazyVGrid(columns: guideColumns, spacing: 14) {
                            guideCard(
                                icon: "bolt.horizontal.fill",
                                tint: ZenPalette.brassGold,
                                title: "Layered Beams & Gravity",
                                text: "A single brass bolt can anchor multiple overlapping planks. Unscrewing one end turns the remaining bolt into a live pivot hinge so gravity swings timber clear of covered sockets."
                            )
                            guideCard(
                                icon: "key.fill",
                                tint: ZenPalette.urushiRed,
                                title: "Brass Keys & Locked Sockets",
                                text: "Sealed bronze keyhole plates block bolt placement until the inlaid key plank drops completely off the bottom of the board, automatically flying up to unlock the socket."
                            )
                            guideCard(
                                icon: "shield.lefthalf.filled",
                                tint: Color(red: 0.44, green: 0.47, blue: 0.51),
                                title: "Forged Kurogane Iron",
                                text: "Hammered cast-iron beams carry over twice the weight of cypress, swinging with deep momentum and resisting shortcuts — the Drill tool cannot bore through iron."
                            )
                            guideCard(
                                icon: "snowflake",
                                tint: ZenPalette.frostBlue,
                                title: "Winter Frost Bolts",
                                text: "Crystalline frost seals a bolt with a countdown badge. Every plank that falls clear of the board cracks one layer of frost until the ice shatters and the bolt unscrews freely."
                            )
                        }
                    }
                    .padding(.horizontal, hSizeClass == .regular ? 36 : 18)
                    .padding(.bottom, 34)
                    .frame(maxWidth: 920)
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }

    private func sectionHeader(_ title: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 19, weight: .bold, design: .serif))
                .foregroundColor(primaryText)
            Text(detail)
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundColor(secondaryText)
        }
    }

    private func themeCard(_ theme: BoardTheme) -> some View {
        let unlocked = store.isThemeUnlocked(theme)
        let active = store.selectedTheme == theme

        let swatchColors: [Color] = {
            switch theme {
            case .hinokiStudio:
                return [Color(red: 0.92, green: 0.84, blue: 0.72), Color(red: 0.80, green: 0.65, blue: 0.45)]
            case .kyotoCedar:
                return [Color(red: 0.76, green: 0.58, blue: 0.41), Color(red: 0.54, green: 0.35, blue: 0.20)]
            case .midnightUrushi:
                return [Color(red: 0.24, green: 0.22, blue: 0.21), Color(red: 0.12, green: 0.11, blue: 0.11)]
            }
        }()

        return Button {
            guard unlocked else {
                SoundManager.shared.playBlockedThud()
                HapticsManager.shared.blockedTap()
                return
            }
            SoundManager.shared.playSoftChime()
            HapticsManager.shared.boltFasten()
            withAnimation(.easeInOut(duration: 0.25)) {
                store.selectTheme(theme)
            }
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(LinearGradient(colors: swatchColors, startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 82)
                        .overlay(
                            HStack(spacing: 14) {
                                Circle().fill(Color.black.opacity(0.45)).frame(width: 14, height: 14)
                                BrassBoltIconView(size: 22)
                                Circle().fill(Color.black.opacity(0.45)).frame(width: 14, height: 14)
                            }
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(ZenPalette.brassGold.opacity(active ? 0.9 : 0.35), lineWidth: active ? 2.5 : 1)
                        )

                    if active {
                        Text("Active")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Capsule().fill(ZenPalette.urushiRed))
                            .padding(8)
                    } else if !unlocked {
                        HStack(spacing: 4) {
                            Image(systemName: "lock.fill")
                            Text("\(theme.requiredStars) ★")
                        }
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.black.opacity(0.6)))
                        .padding(8)
                    }
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(theme.title)
                        .font(.system(size: 16, weight: .bold, design: .serif))
                        .foregroundColor(primaryText)
                    Text(theme.subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(14)
            .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(cardFill))
            .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(active ? ZenPalette.urushiRed : cardBorder, lineWidth: active ? 2 : 1))
        }
        .buttonStyle(.plain)
    }

    private func guideCard(icon: String, tint: Color, title: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(tint)
                .frame(width: 38, height: 38)
                .background(RoundedRectangle(cornerRadius: 11, style: .continuous).fill(tint.opacity(0.16)))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(primaryText)
                Text(text)
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundColor(secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(cardFill))
        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(cardBorder, lineWidth: 1))
    }
}
