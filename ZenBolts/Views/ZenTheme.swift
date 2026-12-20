import SwiftUI

/// Japandi Washi, Hinoki Cypress, Urushi Vermilion & Brushed Brass design tokens.
enum ZenPalette {
    static let washiBackground = Color(red: 0.96, green: 0.93, blue: 0.88)
    static let washiCard = Color(red: 0.99, green: 0.97, blue: 0.94)
    static let washiElevated = Color(red: 0.93, green: 0.88, blue: 0.81)
    static let hinokiBorder = Color(red: 0.78, green: 0.68, blue: 0.55)
    static let sumiInk = Color(red: 0.17, green: 0.14, blue: 0.11)
    static let warmMuted = Color(red: 0.46, green: 0.40, blue: 0.34)
    static let urushiRed = Color(red: 0.75, green: 0.25, blue: 0.18)
    static let brassGold = Color(red: 0.82, green: 0.62, blue: 0.24)
    static let brassLight = Color(red: 0.95, green: 0.83, blue: 0.50)
    static let matchaSage = Color(red: 0.36, green: 0.49, blue: 0.34)
    static let aizomeIndigo = Color(red: 0.21, green: 0.33, blue: 0.43)
    static let frostBlue = Color(red: 0.42, green: 0.69, blue: 0.84)
    static let walnutDark = Color(red: 0.34, green: 0.23, blue: 0.14)
}

/// Calm tatami-linen gradient backdrop that harmonizes with all 3 board themes.
struct ZenWashiBackground: View {
    let theme: BoardTheme

    var body: some View {
        ZStack {
            LinearGradient(
                colors: theme == .midnightUrushi
                    ? [Color(red: 0.14, green: 0.13, blue: 0.12), Color(red: 0.10, green: 0.09, blue: 0.09)]
                    : [ZenPalette.washiBackground, Color(red: 0.91, green: 0.86, blue: 0.78)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Subtle geometric tatami accent rings
            GeometryReader { geo in
                Circle()
                    .stroke(
                        (theme == .midnightUrushi ? ZenPalette.brassGold : ZenPalette.hinokiBorder)
                            .opacity(theme == .midnightUrushi ? 0.08 : 0.16),
                        lineWidth: 1.2
                    )
                    .frame(width: min(geo.size.width, geo.size.height) * 0.92)
                    .position(x: geo.size.width * 0.85, y: geo.size.height * 0.12)

                Circle()
                    .stroke(
                        (theme == .midnightUrushi ? ZenPalette.brassGold : ZenPalette.hinokiBorder)
                            .opacity(theme == .midnightUrushi ? 0.06 : 0.12),
                        lineWidth: 1.0
                    )
                    .frame(width: min(geo.size.width, geo.size.height) * 0.70)
                    .position(x: geo.size.width * 0.12, y: geo.size.height * 0.88)
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
        }
    }
}

/// Decorative tactile brass bolt badge used on Home screen and victory headers.
struct BrassBoltIconView: View {
    var size: CGFloat = 28

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [ZenPalette.brassLight, ZenPalette.brassGold, Color(red: 0.50, green: 0.35, blue: 0.13)],
                        center: .topLeading,
                        startRadius: 1,
                        endRadius: size * 0.7
                    )
                )
                .overlay(
                    Circle()
                        .stroke(Color(red: 0.36, green: 0.25, blue: 0.09), lineWidth: max(1.2, size * 0.06))
                )
            // Cross Phillips recess
            RoundedRectangle(cornerRadius: size * 0.06)
                .fill(Color(red: 0.26, green: 0.17, blue: 0.06))
                .frame(width: size * 0.48, height: size * 0.14)
            RoundedRectangle(cornerRadius: size * 0.06)
                .fill(Color(red: 0.26, green: 0.17, blue: 0.06))
                .frame(width: size * 0.14, height: size * 0.48)
        }
        .frame(width: size, height: size)
        .shadow(color: Color.black.opacity(0.22), radius: 2, x: 0, y: 1.5)
    }
}

/// Tactile lacquered button style with crisp press compression.
struct ZenPrimaryButtonStyle: ButtonStyle {
    var fill: Color = ZenPalette.urushiRed
    var foreground: Color = .white

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(foreground)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [fill.opacity(1.0), fill.opacity(0.86)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color.white.opacity(0.24), lineWidth: 1)
                            .padding(1)
                    )
                    .shadow(color: fill.opacity(0.32), radius: configuration.isPressed ? 2 : 8, x: 0, y: configuration.isPressed ? 1 : 4)
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}
