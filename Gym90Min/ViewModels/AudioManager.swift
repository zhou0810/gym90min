import AVFoundation
import Combine

final class AudioManager: ObservableObject {
    static let shared = AudioManager()

    @Published var isPlaying = false

    private var audioPlayer: AVAudioPlayer?
    private var fadeTimer: Timer?

    private init() {
        configureAudioSession()
    }

    private func configureAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try session.setActive(true)
        } catch {
            print("AudioManager: Failed to configure audio session: \(error)")
        }
    }

    func play(fileName: String) {
        // Try bundle resource first
        let components = fileName.split(separator: ".")
        let name = components.count > 1 ? String(components.dropLast().joined(separator: ".")) : fileName
        let ext = components.count > 1 ? String(components.last!) : "mp3"

        guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
            print("AudioManager: Music file '\(fileName)' not found in bundle - continuing without music")
            return
        }

        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = -1 // Loop indefinitely
            audioPlayer?.volume = 1.0
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            isPlaying = true
        } catch {
            print("AudioManager: Failed to play '\(fileName)': \(error)")
        }
    }

    func stop() {
        fadeTimer?.invalidate()
        fadeTimer = nil
        audioPlayer?.stop()
        audioPlayer = nil
        isPlaying = false
    }

    func pause() {
        audioPlayer?.pause()
        isPlaying = false
    }

    func resume() {
        audioPlayer?.play()
        isPlaying = true
    }

    func crossfade(to newFileName: String, duration: TimeInterval = 2.0) {
        guard let currentPlayer = audioPlayer else {
            play(fileName: newFileName)
            return
        }

        // Prepare new player
        let components = newFileName.split(separator: ".")
        let name = components.count > 1 ? String(components.dropLast().joined(separator: ".")) : newFileName
        let ext = components.count > 1 ? String(components.last!) : "mp3"

        guard let url = Bundle.main.url(forResource: name, withExtension: ext),
              let newPlayer = try? AVAudioPlayer(contentsOf: url) else {
            // If new file not found, just stop current and note it
            print("AudioManager: Crossfade target '\(newFileName)' not found - stopping current music")
            stop()
            return
        }

        newPlayer.numberOfLoops = -1
        newPlayer.volume = 0.0
        newPlayer.prepareToPlay()
        newPlayer.play()

        // Fade out old, fade in new
        let steps = 20
        let interval = duration / Double(steps)
        var step = 0

        fadeTimer?.invalidate()
        fadeTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] timer in
            step += 1
            let fraction = Float(step) / Float(steps)

            currentPlayer.volume = 1.0 - fraction
            newPlayer.volume = fraction

            if step >= steps {
                timer.invalidate()
                self?.fadeTimer = nil
                currentPlayer.stop()
                self?.audioPlayer = newPlayer
                self?.isPlaying = true
            }
        }
    }
}
