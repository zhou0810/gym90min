import Foundation

enum WorkoutPhase: String, CaseIterable, Identifiable {
    case conditioning
    case running

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .conditioning: return "Conditioning"
        case .running: return "Running"
        }
    }

    var duration: TimeInterval {
        #if DEBUG
        switch self {
        case .conditioning: return AppConstants.debugConditioningDuration
        case .running: return AppConstants.debugRunningDuration
        }
        #else
        switch self {
        case .conditioning: return AppConstants.conditioningDuration
        case .running: return AppConstants.runningDuration
        }
        #endif
    }

    var iconName: String {
        switch self {
        case .conditioning: return "figure.mixed.cardio"
        case .running: return "figure.run"
        }
    }

    var musicFileName: String {
        switch self {
        case .conditioning: return AppConstants.calmMusicFile
        case .running: return AppConstants.upbeatMusicFile
        }
    }

    var description: String {
        switch self {
        case .conditioning:
            return "30 minutes of conditioning exercises with meditative music"
        case .running:
            return "60 minutes of running with upbeat music and scenic videos"
        }
    }
}
