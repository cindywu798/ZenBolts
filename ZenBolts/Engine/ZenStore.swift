import Foundation
import SwiftUI

/// Persistent game state, progress across Standard (1-36) + Master/Nightmare (37-54) tracks,
/// coins, boosters, daily streak, and theme unlocks.
@MainActor
final class ZenStore: ObservableObject {
    @Published var highestUnlockedLevel: Int       // Standard Campaign: 1...36
    @Published var highestMasterLevel: Int         // Chapter V Crucible: 37...45 (open immediately!)
    @Published var highestAbyssLevel: Int          // Chapter VI Abyssal: 46...54 (open immediately!)
    @Published var records: [Int: LevelRecord]
    @Published var zenCoins: Int
    @Published var undoCount: Int
    @Published var drillCount: Int
    @Published var extractCount: Int
    @Published var hintCount: Int
    @Published var selectedTheme: BoardTheme
    @Published var dailyCompletedDates: Set<String>
    @Published var dailyStreak: Int
    @Published var soundEnabled: Bool {
        didSet { SoundManager.shared.isSoundEnabled = soundEnabled }
    }
    @Published var ambientEnabled: Bool {
        didSet { SoundManager.shared.isAmbientEnabled = ambientEnabled }
    }
    @Published var hapticsEnabled: Bool {
        didSet { HapticsManager.shared.isEnabled = hapticsEnabled }
    }

    private let defaults = UserDefaults.standard

    private enum Keys {
        static let highestLevel = "ZenBolts.highestLevel"
        static let highestMaster = "ZenBolts.highestMaster"
        static let highestAbyss = "ZenBolts.highestAbyss"
        static let records = "ZenBolts.records.v1"
        static let zenCoins = "ZenBolts.zenCoins"
        static let undoCount = "ZenBolts.undoCount"
        static let drillCount = "ZenBolts.drillCount"
        static let extractCount = "ZenBolts.extractCount"
        static let hintCount = "ZenBolts.hintCount"
        static let selectedTheme = "ZenBolts.selectedTheme"
        static let dailyDates = "ZenBolts.dailyDates"
        static let dailyStreak = "ZenBolts.dailyStreak"
        static let initialized = "ZenBolts.initialized.v1"
    }

    init() {
        let isInit = defaults.bool(forKey: Keys.initialized)
        if !isInit {
            self.highestUnlockedLevel = 1
            self.highestMasterLevel = 37
            self.highestAbyssLevel = 46
            self.records = [:]
            self.zenCoins = 120
            self.undoCount = 6
            self.drillCount = 3
            self.extractCount = 3
            self.hintCount = 5
            self.selectedTheme = .hinokiStudio
            self.dailyCompletedDates = []
            self.dailyStreak = 0
            defaults.set(true, forKey: Keys.initialized)
        } else {
            self.highestUnlockedLevel = max(1, min(36, defaults.integer(forKey: Keys.highestLevel)))
            self.highestMasterLevel = max(37, min(45, defaults.integer(forKey: Keys.highestMaster)))
            self.highestAbyssLevel = max(46, min(54, defaults.integer(forKey: Keys.highestAbyss)))
            if let data = defaults.data(forKey: Keys.records),
               let decoded = try? JSONDecoder().decode([Int: LevelRecord].self, from: data) {
                self.records = decoded
            } else {
                self.records = [:]
            }
            self.zenCoins = defaults.integer(forKey: Keys.zenCoins)
            self.undoCount = defaults.integer(forKey: Keys.undoCount)
            self.drillCount = defaults.integer(forKey: Keys.drillCount)
            self.extractCount = defaults.integer(forKey: Keys.extractCount)
            self.hintCount = defaults.integer(forKey: Keys.hintCount)
            if let raw = defaults.string(forKey: Keys.selectedTheme),
               let theme = BoardTheme(rawValue: raw) {
                self.selectedTheme = theme
            } else {
                self.selectedTheme = .hinokiStudio
            }
            let savedDates = defaults.stringArray(forKey: Keys.dailyDates) ?? []
            self.dailyCompletedDates = Set(savedDates)
            self.dailyStreak = defaults.integer(forKey: Keys.dailyStreak)
        }

        self.soundEnabled = SoundManager.shared.isSoundEnabled
        self.ambientEnabled = SoundManager.shared.isAmbientEnabled
        self.hapticsEnabled = HapticsManager.shared.isEnabled

        if !isInit {
            save()
        }
    }

    // MARK: - Computed Metrics

    var totalLevels: Int {
        LevelCatalog.campaign.count
    }

    var totalStars: Int {
        records.values.reduce(0) { $0 + $1.stars }
    }

    var maxStars: Int {
        totalLevels * 3
    }

    var clearedLevelCount: Int {
        records.count
    }

    var nightmareClearedCount: Int {
        (37...54).filter { records[$0] != nil }.count
    }

    var nextNightmareLevel: Int {
        if highestMasterLevel <= 45 && records[45] == nil {
            return highestMasterLevel
        }
        return highestAbyssLevel
    }

    var todayDateKey: String {
        LevelCatalog.utcDateKey()
    }

    var isTodayDailyCompleted: Bool {
        dailyCompletedDates.contains(todayDateKey)
    }

    func starsForChapter(_ chapter: ChapterInfo) -> Int {
        chapter.levelRange.reduce(0) { $0 + (records[$1]?.stars ?? 0) }
    }

    func isLevelUnlocked(_ number: Int) -> Bool {
        if number <= 36 {
            return number <= highestUnlockedLevel
        } else if number <= 45 {
            return number <= highestMasterLevel
        } else {
            return number <= highestAbyssLevel
        }
    }

    func isThemeUnlocked(_ theme: BoardTheme) -> Bool {
        totalStars >= theme.requiredStars
    }

    func selectTheme(_ theme: BoardTheme) {
        guard isThemeUnlocked(theme) else { return }
        selectedTheme = theme
        save()
    }

    // MARK: - Boosters

    func count(for tool: BoosterTool) -> Int {
        switch tool {
        case .undo:    return undoCount
        case .drill:   return drillCount
        case .extract: return extractCount
        case .hint:    return hintCount
        }
    }

    @discardableResult
    func consumeBooster(_ tool: BoosterTool) -> Bool {
        switch tool {
        case .undo:
            guard undoCount > 0 else { return false }
            undoCount -= 1
        case .drill:
            guard drillCount > 0 else { return false }
            drillCount -= 1
        case .extract:
            guard extractCount > 0 else { return false }
            extractCount -= 1
        case .hint:
            guard hintCount > 0 else { return false }
            hintCount -= 1
        }
        save()
        return true
    }

    @discardableResult
    func buyBoosterWithCoins(_ tool: BoosterTool) -> Bool {
        guard zenCoins >= tool.coinCost else { return false }
        zenCoins -= tool.coinCost
        switch tool {
        case .undo:    undoCount += 2
        case .drill:   drillCount += 1
        case .extract: extractCount += 1
        case .hint:    hintCount += 2
        }
        SoundManager.shared.playSoftChime()
        HapticsManager.shared.boltFasten()
        save()
        return true
    }

    // MARK: - Level Completion

    struct CompletionReward {
        let stars: Int
        let coinsEarned: Int
        let isNewBest: Bool
        let unlockedNextLevel: Int?
    }

    func recordCompletion(
        blueprint: LevelBlueprint,
        moves: Int,
        seconds: Int,
        boostersUsed: Int
    ) -> CompletionReward {
        let stars: Int
        if moves <= blueprint.parMoves && seconds <= blueprint.parSeconds && boostersUsed <= 1 {
            stars = 3
        } else if moves <= blueprint.parMoves + 5 && boostersUsed <= 2 {
            stars = 2
        } else {
            stars = 1
        }

        if blueprint.isDaily, let dateKey = blueprint.dailyDateKey {
            let firstTimeToday = !dailyCompletedDates.contains(dateKey)
            dailyCompletedDates.insert(dateKey)
            if firstTimeToday {
                dailyStreak = computeStreak(endingAt: dateKey)
                zenCoins += 60
                undoCount += 1
                hintCount += 1
            } else {
                zenCoins += 15
            }
            save()
            return CompletionReward(
                stars: stars,
                coinsEarned: firstTimeToday ? 60 : 15,
                isNewBest: firstTimeToday,
                unlockedNextLevel: nil
            )
        }

        let existing = records[blueprint.number]
        let isFirstClear = (existing == nil)
        let isNewBest: Bool
        if let prev = existing {
            let improved = stars > prev.stars || moves < prev.bestMoves || seconds < prev.bestSeconds
            records[blueprint.number] = LevelRecord(
                stars: max(prev.stars, stars),
                bestMoves: min(prev.bestMoves, moves),
                bestSeconds: min(prev.bestSeconds, seconds)
            )
            isNewBest = improved
        } else {
            records[blueprint.number] = LevelRecord(stars: stars, bestMoves: moves, bestSeconds: seconds)
            isNewBest = true
        }

        var unlockedNext: Int? = nil
        if blueprint.number <= 36 {
            if blueprint.number >= highestUnlockedLevel && blueprint.number < 36 {
                highestUnlockedLevel = blueprint.number + 1
                unlockedNext = highestUnlockedLevel
            }
        } else if blueprint.number <= 45 {
            if blueprint.number >= highestMasterLevel && blueprint.number < 45 {
                highestMasterLevel = blueprint.number + 1
                unlockedNext = highestMasterLevel
            }
        } else {
            if blueprint.number >= highestAbyssLevel && blueprint.number < totalLevels {
                highestAbyssLevel = blueprint.number + 1
                unlockedNext = highestAbyssLevel
            }
        }

        let tierBonus = blueprint.isNightmare ? 30 : 0
        let coinsEarned = isFirstClear ? (25 + tierBonus + stars * 12) : (10 + stars * 4)
        zenCoins += coinsEarned

        if isFirstClear && blueprint.number % 3 == 0 {
            undoCount += 1
            hintCount += 1
        }
        if isFirstClear && (blueprint.number % 9 == 0 || blueprint.isNightmare) {
            drillCount += 1
            if blueprint.number % 3 == 0 {
                extractCount += 1
            }
        }

        save()
        return CompletionReward(
            stars: stars,
            coinsEarned: coinsEarned,
            isNewBest: isNewBest,
            unlockedNextLevel: unlockedNext
        )
    }

    private func computeStreak(endingAt dateKey: String) -> Int {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "yyyy-MM-dd"
        guard let endDate = formatter.date(from: dateKey) else { return 1 }

        var count = 0
        var cursor = endDate
        let cal = formatter.calendar!
        while dailyCompletedDates.contains(formatter.string(from: cursor)) {
            count += 1
            guard let prev = cal.date(byAdding: .day, value: -1, to: cursor) else { break }
            cursor = prev
        }
        return max(1, count)
    }

    func resetAllProgress() {
        highestUnlockedLevel = 1
        highestMasterLevel = 37
        highestAbyssLevel = 46
        records = [:]
        zenCoins = 120
        undoCount = 6
        drillCount = 3
        extractCount = 3
        hintCount = 5
        selectedTheme = .hinokiStudio
        dailyCompletedDates = []
        dailyStreak = 0
        save()
    }

    private func save() {
        defaults.set(highestUnlockedLevel, forKey: Keys.highestLevel)
        defaults.set(highestMasterLevel, forKey: Keys.highestMaster)
        defaults.set(highestAbyssLevel, forKey: Keys.highestAbyss)
        if let data = try? JSONEncoder().encode(records) {
            defaults.set(data, forKey: Keys.records)
        }
        defaults.set(zenCoins, forKey: Keys.zenCoins)
        defaults.set(undoCount, forKey: Keys.undoCount)
        defaults.set(drillCount, forKey: Keys.drillCount)
        defaults.set(extractCount, forKey: Keys.extractCount)
        defaults.set(hintCount, forKey: Keys.hintCount)
        defaults.set(selectedTheme.rawValue, forKey: Keys.selectedTheme)
        defaults.set(Array(dailyCompletedDates).sorted(), forKey: Keys.dailyDates)
        defaults.set(dailyStreak, forKey: Keys.dailyStreak)
    }
}
