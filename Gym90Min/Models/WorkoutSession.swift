import Foundation

enum WorkoutMode {
    case full        // Full 90-min workout (conditioning then running)
    case conditioning // Just conditioning phase
    case running     // Just running phase
}

struct WorkoutSession {
    var mode: WorkoutMode
    var currentPhase: WorkoutPhase
    var elapsedSeconds: TimeInterval = 0
    var isActive: Bool = false
    var isPaused: Bool = false
    var isComplete: Bool = false

    var remainingSeconds: TimeInterval {
        max(currentPhase.duration - elapsedSeconds, 0)
    }

    var progress: Double {
        guard currentPhase.duration > 0 else { return 0 }
        return min(elapsedSeconds / currentPhase.duration, 1.0)
    }

    var formattedTimeRemaining: String {
        let total = Int(remainingSeconds)
        let minutes = total / 60
        let seconds = total % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var isPhaseComplete: Bool {
        elapsedSeconds >= currentPhase.duration
    }

    init(mode: WorkoutMode) {
        self.mode = mode
        switch mode {
        case .full, .conditioning:
            self.currentPhase = .conditioning
        case .running:
            self.currentPhase = .running
        }
    }
}
