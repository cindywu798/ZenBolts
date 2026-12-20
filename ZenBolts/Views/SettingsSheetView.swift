import SwiftUI

struct SettingsSheetView: View {
    @EnvironmentObject private var store: ZenStore
    @Environment(\.dismiss) private var dismiss
    @State private var confirmReset = false

    var body: some View {
        NavigationStack {
            List {
                Section("Audio & Tactile") {
                    Toggle(isOn: $store.soundEnabled) {
                        Label("Wood & Brass SFX", systemImage: "speaker.wave.2.fill")
                    }
                    .tint(ZenPalette.urushiRed)

                    Toggle(isOn: $store.ambientEnabled) {
                        Label("Bamboo Garden Breeze", systemImage: "wind")
                    }
                    .tint(ZenPalette.matchaSage)
                    .disabled(!store.soundEnabled)

                    Toggle(isOn: $store.hapticsEnabled) {
                        Label("Haptic Feedback", systemImage: "hand.tap.fill")
                    }
                    .tint(ZenPalette.brassGold)
                }

                Section("Progress") {
                    HStack {
                        Text("Levels Cleared")
                        Spacer()
                        Text("\(store.clearedLevelCount) / \(store.totalLevels)")
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Text("Total Stars")
                        Spacer()
                        Text("\(store.totalStars) / \(store.maxStars)")
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Text("Daily Zen Streak")
                        Spacer()
                        Text("\(store.dailyStreak) day\(store.dailyStreak == 1 ? "" : "s")")
                            .foregroundColor(.secondary)
                    }

                    Button(role: .destructive) {
                        confirmReset = true
                    } label: {
                        Label("Reset All Progress", systemImage: "arrow.counterclockwise")
                    }
                }

                Section("About ZenBolts") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0")
                            .foregroundColor(.secondary)
                    }
                    Text("Handcrafted Japanese Hinoki wood & lacquer physics puzzle designed for iPhone and iPad. Zero ads, zero tracking, 100% offline-ready.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .fontWeight(.semibold)
                }
            }
            .alert("Reset All Progress?", isPresented: $confirmReset) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    store.resetAllProgress()
                    dismiss()
                }
            } message: {
                Text("This will clear your stars, unlocked chapters, daily streak, and workshop themes.")
            }
        }
    }
}
