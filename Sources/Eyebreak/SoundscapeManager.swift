import AppKit
import AVFoundation
import Combine

// Evidence: docs/EVIDENCE.md § 6. Pink noise has the best evidence-to-pleasantness ratio;
// brown noise is popular but unstudied; white noise is well studied but can sound harsh;
// rain and stream mask speech as well as white noise and are preferred by users. All are
// generated procedurally (no bundled audio files).

enum FocusSound: String, CaseIterable, Identifiable {
    case pinkNoise = "Pink Noise"
    case brownNoise = "Brown Noise"
    case whiteNoise = "White Noise"
    case rain = "Rain"
    case stream = "Stream"

    var id: String { rawValue }

    var label: String {
        switch self {
        case .pinkNoise: return String(localized: "Pink Noise")
        case .brownNoise: return String(localized: "Brown Noise")
        case .whiteNoise: return String(localized: "White Noise")
        case .rain: return String(localized: "Rain")
        case .stream: return String(localized: "Stream")
        }
    }

    var icon: String {
        switch self {
        case .pinkNoise, .brownNoise, .whiteNoise: return "waveform"
        case .rain: return "cloud.rain"
        case .stream: return "water.waves"
        }
    }

    var detail: String {
        switch self {
        case .pinkNoise: return String(localized: "Balanced and natural, with the best evidence for sustained attention.")
        case .brownNoise: return String(localized: "Deep and warm, emphasising low frequencies.")
        case .whiteNoise: return String(localized: "Even across all frequencies. Effective but can sound harsh.")
        case .rain: return String(localized: "Steady rain, good at masking distracting speech.")
        case .stream: return String(localized: "A flowing stream, steady and calming.")
        }
    }
}

final class SoundscapeManager: ObservableObject {
    @Published private(set) var isPlaying = false

    private let settings: AppSettings
    private var engine: AVAudioEngine?
    private var wantsPlaying = false
    private var autoPlayed = false
    private var pauseSources: PauseSource = []

    struct PauseSource: OptionSet {
        let rawValue: Int
        static let userPause  = PauseSource(rawValue: 1 << 0)
        static let microphone = PauseSource(rawValue: 1 << 1)
        static let onBreak    = PauseSource(rawValue: 1 << 2)
    }
    private var cancellables = Set<AnyCancellable>()

    init(settings: AppSettings = .shared) {
        self.settings = settings

        settings.$focusSoundType
            .dropFirst()
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self, self.wantsPlaying else { return }
                self.restart()
            }
            .store(in: &cancellables)

        settings.$focusSoundVolume
            .dropFirst()
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] volume in
                self?.engine?.mainMixerNode.outputVolume = SoundscapeManager.linearVolume(from: volume)
            }
            .store(in: &cancellables)

        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(handleWake),
            name: NSWorkspace.didWakeNotification, object: nil)

        NotificationCenter.default.addObserver(
            self, selector: #selector(handleRouteChange),
            name: .AVAudioEngineConfigurationChange, object: nil)
    }

    deinit {
        engine?.stop()
        NSWorkspace.shared.notificationCenter.removeObserver(self)
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Controls

    func play() {
        wantsPlaying = true
        if !isPlaying { startEngine() }
    }

    func stop() {
        wantsPlaying = false
        autoPlayed = false
        if isPlaying { stopEngine() }
    }

    func toggle() {
        if wantsPlaying { stop() } else { play() }
    }

    func setPaused(_ paused: Bool) {
        updatePause(.userPause, active: paused)
    }

    func setMicPaused(_ micOn: Bool) {
        updatePause(.microphone, active: micOn)
    }

    func setBreak(_ onBreak: Bool) {
        guard !settings.focusSoundContinuous else { return }
        updatePause(.onBreak, active: onBreak)
    }

    private func updatePause(_ source: PauseSource, active: Bool) {
        if active {
            pauseSources.insert(source)
            if isPlaying { stopEngine() }
        } else {
            pauseSources.remove(source)
            if pauseSources.isEmpty && wantsPlaying && !isPlaying {
                startEngine()
            }
        }
    }

    func pomodoroFocusStarted() {
        guard settings.focusSoundAutoPlay, !wantsPlaying else { return }
        autoPlayed = true
        play()
    }

    func pomodoroFocusEnded() {
        guard autoPlayed else { return }
        autoPlayed = false
        stop()
    }

    // MARK: - Engine

    @objc private func handleWake() {
        guard isPlaying else { return }
        restart()
    }

    @objc private func handleRouteChange(_ note: Notification) {
        guard note.object as? AVAudioEngine === engine else { return }
        DispatchQueue.main.async { [weak self] in
            guard let self, self.isPlaying else { return }
            self.stop()
        }
    }

    /// Maps 0–100% to a perceptual volume curve: -40 dB at 1% to 0 dB at 100%.
    /// A linear slider feels right because each step is a constant change in dB.
    static func linearVolume(from percent: Int) -> Float {
        guard percent > 0 else { return 0 }
        let dB: Float = -40 * (1 - Float(min(percent, 100)) / 100)
        return powf(10, dB / 20)
    }

    private func startEngine() {
        stopEngine()

        let engine = AVAudioEngine()
        let sampleRate: Double = 44100
        guard let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1) else { return }

        let sound = settings.focusSoundType
        let state = NoiseGenerator()
        let sourceNode = AVAudioSourceNode(format: format) { _, _, frameCount, audioBufferList -> OSStatus in
            let abl = UnsafeMutableAudioBufferListPointer(audioBufferList)
            guard let buf = abl.first, let data = buf.mData?.assumingMemoryBound(to: Float.self) else { return noErr }
            let rate = Float(sampleRate)
            for i in 0..<Int(frameCount) {
                data[i] = state.next(sound: sound, sampleRate: rate)
            }
            return noErr
        }

        engine.attach(sourceNode)
        engine.connect(sourceNode, to: engine.mainMixerNode, format: format)
        engine.mainMixerNode.outputVolume = Self.linearVolume(from: settings.focusSoundVolume)

        do {
            try engine.start()
            self.engine = engine
            isPlaying = true
        } catch {
            engine.stop()
        }
    }

    private func stopEngine() {
        engine?.stop()
        engine = nil
        isPlaying = false
    }

    private func restart() {
        stopEngine()
        if wantsPlaying { startEngine() }
    }
}

// MARK: - Procedural Noise

/// All mutable state lives here, owned by one render closure at a time. The main thread
/// never touches it while the engine is running.
private final class NoiseGenerator {
    // Pink (Voss-McCartney)
    private var pinkRows = [Float](repeating: 0, count: 16)
    private var pinkSum: Float = 0
    private var pinkIndex: UInt32 = 0

    // Brown (random walk)
    private var brownLast: Float = 0

    // Rain modulation
    private var rainPhase: Float = 0
    private var rainDropTimer: Float = 0
    private var rainIntensity: Float = 0.5

    // Stream modulation
    private var streamFlowPhase: Float = 0
    private var streamRipplePhase: Float = 0

    func next(sound: FocusSound, sampleRate: Float) -> Float {
        switch sound {
        case .whiteNoise:  return white() * 0.25
        case .pinkNoise:   return pink() * 0.5
        case .brownNoise:  return brown() * 0.7
        case .rain:        return rain(sampleRate: sampleRate) * 0.45
        case .stream:      return stream(sampleRate: sampleRate) * 0.45
        }
    }

    // MARK: White
    private func white() -> Float {
        Float.random(in: -1...1)
    }

    // MARK: Pink — Voss-McCartney algorithm
    private func pink() -> Float {
        let rows = 16
        pinkIndex &+= 1
        var changed = pinkIndex
        var depth = 0
        while changed & 1 == 0 && depth < rows {
            changed >>= 1
            depth += 1
        }
        for row in 0...min(depth, rows - 1) {
            let old = pinkRows[row]
            let new = Float.random(in: -1...1)
            pinkSum -= old
            pinkSum += new
            pinkRows[row] = new
        }
        return (pinkSum + Float.random(in: -1...1)) / Float(rows + 1)
    }

    // MARK: Brown — integrated white noise with drift correction
    private func brown() -> Float {
        brownLast += Float.random(in: -0.08...0.08)
        brownLast = max(-1, min(1, brownLast))
        brownLast *= 0.998
        return brownLast
    }

    // MARK: Rain — shaped noise with drop modulation
    private func rain(sampleRate: Float) -> Float {
        let base = pink()

        rainPhase += 0.04 / sampleRate
        if rainPhase > 1 { rainPhase -= 1 }
        let breath = 0.65 + 0.35 * sinf(rainPhase * .pi * 2)

        rainDropTimer -= 1 / sampleRate
        if rainDropTimer <= 0 {
            rainDropTimer = Float.random(in: 0.01...0.06)
            rainIntensity = Float.random(in: 0.4...1)
        }
        rainIntensity = max(0, rainIntensity - 0.3 / sampleRate)

        return base * breath * (0.7 + 0.3 * rainIntensity)
    }

    // MARK: Stream — mixed noise with flow modulation
    private func stream(sampleRate: Float) -> Float {
        let base = brown() * 0.6 + pink() * 0.4

        streamFlowPhase += 0.12 / sampleRate
        if streamFlowPhase > 1 { streamFlowPhase -= 1 }
        let flow = 0.75 + 0.25 * sinf(streamFlowPhase * .pi * 2)

        streamRipplePhase += 0.9 / sampleRate
        if streamRipplePhase > 1 { streamRipplePhase -= 1 }
        let ripple = 1 + 0.08 * sinf(streamRipplePhase * .pi * 2)

        return base * flow * ripple
    }
}
