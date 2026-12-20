import AVFoundation
import Foundation

/// Lock-free DSP generator for a soft Japanese bamboo garden breeze soundscape.
private final class BambooBreezeDSP {
    var enabled: Bool = false
    var targetGain: Float = 0.0
    var currentGain: Float = 0.0

    private var rngState: UInt64 = 0x517C_C1B7_2722_0A95
    private var b0: Float = 0
    private var b1: Float = 0
    private var b2: Float = 0
    private var b3: Float = 0
    private var b4: Float = 0
    private var b5: Float = 0
    private var b6: Float = 0
    private var lpState: Float = 0
    private var lfoPhase: Double = 0
    private let sampleRate: Double = 44_100.0

    private func nextWhite() -> Float {
        var x = rngState
        x ^= x >> 12
        x ^= x << 25
        x ^= x >> 27
        rngState = x
        let mixed = x &* 2_685_821_657_736_338_717
        let normalized = Double(mixed >> 11) / Double(1 << 53)
        return Float(normalized * 2.0 - 1.0)
    }

    func nextSample() -> Float {
        let step: Float = 0.00035
        if currentGain < targetGain {
            currentGain = min(targetGain, currentGain + step)
        } else if currentGain > targetGain {
            currentGain = max(targetGain, currentGain - step)
        }
        guard enabled || currentGain > 0.0001 else { return 0 }

        let white = nextWhite()
        b0 = 0.99886 * b0 + white * 0.0555179
        b1 = 0.99332 * b1 + white * 0.0750759
        b2 = 0.96900 * b2 + white * 0.1538520
        b3 = 0.86650 * b3 + white * 0.3104856
        b4 = 0.55000 * b4 + white * 0.5329522
        b5 = -0.7616 * b5 - white * 0.0168980
        let pink = (b0 + b1 + b2 + b3 + b4 + b5 + b6 + white * 0.5362) * 0.025
        b6 = white * 0.115926

        // Gentle breeze swell LFO (~0.09 Hz)
        lfoPhase += (2.0 * Double.pi * 0.09) / sampleRate
        if lfoPhase > 2.0 * Double.pi { lfoPhase -= 2.0 * Double.pi }
        let breeze = Float(0.60 + 0.40 * sin(lfoPhase))

        // Warm low-pass smoothing for distant leaves
        lpState = lpState + 0.045 * (pink - lpState)
        return lpState * breeze * currentGain
    }
}

/// Procedural Japanese woodworking & Zen chime audio engine (zero external audio files, polite .ambient).
final class SoundManager {
    static let shared = SoundManager()

    var isSoundEnabled: Bool {
        get {
            if UserDefaults.standard.object(forKey: "ZenBolts.soundEnabled") == nil { return true }
            return UserDefaults.standard.bool(forKey: "ZenBolts.soundEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "ZenBolts.soundEnabled")
            syncAmbientState()
        }
    }

    var isAmbientEnabled: Bool {
        get {
            if UserDefaults.standard.object(forKey: "ZenBolts.ambientEnabled") == nil { return false }
            return UserDefaults.standard.bool(forKey: "ZenBolts.ambientEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "ZenBolts.ambientEnabled")
            syncAmbientState()
        }
    }

    private let engine = AVAudioEngine()
    private let playerNodes: [AVAudioPlayerNode]
    private var nextNodeIndex = 0
    private let audioFormat: AVAudioFormat
    private let breezeDSP = BambooBreezeDSP()
    private var ambientNode: AVAudioSourceNode?
    private var isConfigured = false
    private var lastWoodSoundTime: CFAbsoluteTime = 0

    // Japanese Yo pentatonic scale (D5, E5, G5, A5, B5, D6)
    private let zenScale: [Double] = [587.33, 659.25, 783.99, 880.00, 987.77, 1174.66]

    private init() {
        self.audioFormat = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
        self.playerNodes = (0..<8).map { _ in AVAudioPlayerNode() }
        configureEngineIfNeeded()
        observeAudioSession()
        syncAmbientState()
    }

    private func observeAudioSession() {
        #if os(iOS)
        NotificationCenter.default.addObserver(
            forName: AVAudioSession.silenceSecondaryAudioHintNotification,
            object: AVAudioSession.sharedInstance(),
            queue: .main
        ) { [weak self] _ in
            self?.syncAmbientState()
        }
        NotificationCenter.default.addObserver(
            forName: AVAudioSession.interruptionNotification,
            object: AVAudioSession.sharedInstance(),
            queue: .main
        ) { [weak self] _ in
            self?.syncAmbientState()
        }
        #endif
    }

    private var shouldSilenceAmbientForOtherAudio: Bool {
        #if os(iOS)
        return AVAudioSession.sharedInstance().secondaryAudioShouldBeSilencedHint
        #else
        return false
        #endif
    }

    private func configureEngineIfNeeded() {
        guard !isConfigured else { return }
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.ambient, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif

        for node in playerNodes {
            engine.attach(node)
            engine.connect(node, to: engine.mainMixerNode, format: audioFormat)
        }

        let capturedDSP = breezeDSP
        let source = AVAudioSourceNode(format: audioFormat) { _, _, frameCount, audioBufferList -> OSStatus in
            let ablPointer = UnsafeMutableAudioBufferListPointer(audioBufferList)
            let frames = Int(frameCount)
            for frame in 0..<frames {
                let sample = capturedDSP.nextSample()
                for buffer in ablPointer {
                    if let data = buffer.mData {
                        data.assumingMemoryBound(to: Float.self)[frame] = sample
                    }
                }
            }
            return noErr
        }
        ambientNode = source
        engine.attach(source)
        engine.connect(source, to: engine.mainMixerNode, format: audioFormat)

        engine.prepare()
        do {
            try engine.start()
            isConfigured = true
        } catch {
            isConfigured = false
        }
    }

    private func ensureRunning() -> Bool {
        guard isSoundEnabled else { return false }
        if !isConfigured { configureEngineIfNeeded() }
        if !engine.isRunning {
            try? engine.start()
        }
        return engine.isRunning
    }

    func syncAmbientState() {
        let shouldPlay = isSoundEnabled && isAmbientEnabled && !shouldSilenceAmbientForOtherAudio
        if shouldPlay {
            guard ensureRunning() else { return }
            breezeDSP.enabled = true
            breezeDSP.targetGain = 0.72
        } else {
            breezeDSP.enabled = false
            breezeDSP.targetGain = 0.0
        }
    }

    func setSceneActive(_ active: Bool) {
        if active {
            syncAmbientState()
        } else {
            breezeDSP.enabled = false
            breezeDSP.targetGain = 0.0
        }
    }

    // MARK: - Core Procedural Synthesizers

    private func scheduleSynth(duration: Double, generator: (Double, Double) -> Float) {
        guard ensureRunning() else { return }
        let sr = audioFormat.sampleRate
        let frames = AVAudioFrameCount(max(1, Int(sr * duration)))
        guard let buffer = AVAudioPCMBuffer(pcmFormat: audioFormat, frameCapacity: frames),
              let ptr = buffer.floatChannelData?[0] else { return }
        buffer.frameLength = frames

        for i in 0..<Int(frames) {
            let t = Double(i) / Double(frames)
            let timeSec = Double(i) / sr
            ptr[i] = generator(t, timeSec)
        }

        let node = playerNodes[nextNodeIndex]
        nextNodeIndex = (nextNodeIndex + 1) % playerNodes.count
        node.scheduleBuffer(buffer, at: nil, options: [], completionHandler: nil)
        if !node.isPlaying {
            node.play()
        }
    }

    // MARK: - Tactile Japanese Woodworking & Zen SFX

    /// Crisp rising brass unscrew ratchet click.
    func playUnscrew() {
        var phase = 0.0
        let sr = audioFormat.sampleRate
        scheduleSynth(duration: 0.085) { t, _ in
            let freq = 420.0 + 420.0 * t
            phase += (2.0 * Double.pi * freq) / sr
            let ratchet = 0.65 + 0.35 * sin(t * Double.pi * 6.0)
            let env = min(1.0, t * 35.0) * pow(1.0 - t, 1.8)
            let sig = (sin(phase) * 0.72 + sin(phase * 2.4) * 0.28) * ratchet
            return Float(sig * env) * 0.14
        }
    }

    /// Seated wooden thock + snug brass fastening detent.
    func playScrewIn() {
        var phase = 0.0
        let sr = audioFormat.sampleRate
        scheduleSynth(duration: 0.095) { t, _ in
            let freq = 620.0 - 380.0 * pow(t, 0.7)
            phase += (2.0 * Double.pi * freq) / sr
            let env = min(1.0, t * 50.0) * pow(1.0 - t, 2.3)
            let body = sin(phase) * 0.8 + sin(phase * 1.98) * 0.2
            return Float(body * env) * 0.19
        }
    }

    /// Hollow resonant Hyoshigi wood-block knock scaled by physics collision strength.
    func playWoodClack(intensity: Double = 0.6) {
        let now = CFAbsoluteTimeGetCurrent()
        guard now - lastWoodSoundTime > 0.065 else { return }
        lastWoodSoundTime = now

        let vol = Float(max(0.04, min(0.18, intensity * 0.18)))
        let pitchJitter = 1.0 + Double((Int(now * 1000) % 17) - 8) * 0.014
        let f1 = 365.0 * pitchJitter
        let f2 = 910.0 * pitchJitter
        let sr = audioFormat.sampleRate
        var p1 = 0.0
        var p2 = 0.0
        scheduleSynth(duration: 0.065) { t, _ in
            p1 += (2.0 * Double.pi * f1) / sr
            p2 += (2.0 * Double.pi * f2) / sr
            let env = min(1.0, t * 80.0) * pow(1.0 - t, 3.4)
            let tone = sin(p1) * 0.65 + sin(p2) * 0.35
            return Float(tone * env) * vol
        }
    }

    /// Deep damped Kurogane iron impact resonance.
    func playIronClank(intensity: Double = 0.65) {
        let now = CFAbsoluteTimeGetCurrent()
        guard now - lastWoodSoundTime > 0.075 else { return }
        lastWoodSoundTime = now

        let vol = Float(max(0.05, min(0.17, intensity * 0.16)))
        let sr = audioFormat.sampleRate
        var p1 = 0.0
        var p2 = 0.0
        var p3 = 0.0
        scheduleSynth(duration: 0.14) { t, _ in
            p1 += (2.0 * Double.pi * 245.0) / sr
            p2 += (2.0 * Double.pi * 612.0) / sr
            p3 += (2.0 * Double.pi * 1140.0) / sr
            let env = min(1.0, t * 90.0) * pow(1.0 - t, 2.8)
            let sig = sin(p1) * 0.55 + sin(p2) * 0.30 + sin(p3) * 0.15
            return Float(sig * env) * vol
        }
    }

    /// Serene pentatonic koto / furin wind chime when a wooden beam drops clear!
    func playPlankCleared(comboIndex: Int) {
        let freq = zenScale[comboIndex % zenScale.count]
        let sr = audioFormat.sampleRate
        var p1 = 0.0
        var p2 = 0.0
        scheduleSynth(duration: 0.42) { t, _ in
            p1 += (2.0 * Double.pi * freq) / sr
            p2 += (2.0 * Double.pi * freq * 2.002) / sr
            let attack = min(1.0, t * 60.0)
            let decay = pow(1.0 - t, 2.2)
            let chime = sin(p1) * 0.78 + sin(p2) * 0.22 * (1.0 - t)
            return Float(chime * attack * decay) * 0.17
        }
    }

    /// Crisp brass keyhole latch turn + bright harmonic shimmer.
    func playKeyUnlock() {
        let freqs: [Double] = [783.99, 1174.66, 1567.98]
        for (idx, freq) in freqs.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(idx) * 0.055) { [weak self] in
                guard let self else { return }
                let sr = self.audioFormat.sampleRate
                var p = 0.0
                self.scheduleSynth(duration: 0.24) { t, _ in
                    p += (2.0 * Double.pi * freq) / sr
                    let env = min(1.0, t * 70.0) * pow(1.0 - t, 2.1)
                    return Float((sin(p) * 0.8 + sin(p * 3.0) * 0.12) * env) * 0.14
                }
            }
        }
    }

    /// Winter frost crystalline crack / shatter.
    func playFrostCrack(shattered: Bool) {
        let baseFreq = shattered ? 1760.0 : 1318.5
        let sr = audioFormat.sampleRate
        var p1 = 0.0
        var p2 = 0.0
        scheduleSynth(duration: shattered ? 0.26 : 0.14) { t, _ in
            p1 += (2.0 * Double.pi * baseFreq) / sr
            p2 += (2.0 * Double.pi * baseFreq * 1.498) / sr
            let env = min(1.0, t * 90.0) * pow(1.0 - t, 2.6)
            return Float((sin(p1) * 0.6 + sin(p2) * 0.4) * env) * 0.13
        }
    }

    /// Low muted wooden tap when tapping a blocked or locked hole.
    func playBlockedThud() {
        let sr = audioFormat.sampleRate
        var p = 0.0
        scheduleSynth(duration: 0.08) { t, _ in
            let freq = 185.0 - 65.0 * t
            p += (2.0 * Double.pi * freq) / sr
            let env = min(1.0, t * 45.0) * pow(1.0 - t, 2.6)
            return Float(sin(p) * env) * 0.18
        }
    }

    /// Woody auger drill whirl + pop.
    func playDrillHole() {
        let sr = audioFormat.sampleRate
        var p = 0.0
        scheduleSynth(duration: 0.19) { t, _ in
            let freq = 260.0 + 460.0 * t + 75.0 * sin(t * Double.pi * 18.0)
            p += (2.0 * Double.pi * freq) / sr
            let env = min(1.0, t * 25.0) * pow(1.0 - t, 1.5)
            return Float((sin(p) * 0.7 + sin(p * 2.0) * 0.3) * env) * 0.15
        }
    }

    /// Metallic pliers snip & bolt extraction.
    func playExtractBolt() {
        let sr = audioFormat.sampleRate
        var p = 0.0
        scheduleSynth(duration: 0.11) { t, _ in
            let freq = 960.0 - 520.0 * t
            p += (2.0 * Double.pi * freq) / sr
            let env = min(1.0, t * 80.0) * pow(1.0 - t, 2.5)
            return Float((sin(p) * 0.65 + sin(p * 2.7) * 0.35) * env) * 0.16
        }
    }

    /// Warm bamboo bell for Hint & UI taps.
    func playSoftChime() {
        let sr = audioFormat.sampleRate
        var p = 0.0
        scheduleSynth(duration: 0.22) { t, _ in
            p += (2.0 * Double.pi * 783.99) / sr
            let env = min(1.0, t * 50.0) * pow(1.0 - t, 2.2)
            return Float(sin(p) * env) * 0.12
        }
    }

    /// Ascending koto arpeggio + temple singing-bowl chord on Level Clear!
    func playLevelVictory() {
        let notes: [Double] = [587.33, 659.25, 783.99, 880.00, 1174.66]
        for (idx, freq) in notes.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(idx) * 0.085) { [weak self] in
                guard let self else { return }
                let sr = self.audioFormat.sampleRate
                var p1 = 0.0
                var p2 = 0.0
                self.scheduleSynth(duration: idx == notes.count - 1 ? 0.85 : 0.42) { t, _ in
                    p1 += (2.0 * Double.pi * freq) / sr
                    p2 += (2.0 * Double.pi * freq * 2.0) / sr
                    let env = min(1.0, t * 50.0) * pow(1.0 - t, 1.7)
                    return Float((sin(p1) * 0.82 + sin(p2) * 0.18) * env) * 0.16
                }
            }
        }
    }
}
