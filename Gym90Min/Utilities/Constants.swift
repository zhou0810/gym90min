import Foundation

enum AppConstants {
    // MARK: - Durations (seconds)
    static let conditioningDuration: TimeInterval = 30 * 60  // 30 minutes
    static let runningDuration: TimeInterval = 60 * 60       // 60 minutes

    // Debug durations for testing
    static let debugConditioningDuration: TimeInterval = 30  // 30 seconds
    static let debugRunningDuration: TimeInterval = 60       // 60 seconds

    // MARK: - Music Files
    static let calmMusicFile = "calm-ambient.mp3"
    static let upbeatMusicFile = "upbeat-running.mp3"

    // MARK: - YouTube Video IDs for Scenic Running
    static let defaultYouTubeVideos: [String] = [
        "DQBCdbV2Enc",
        "KiEN4HxM4ic",
        "7ZMUtQg7Qwg",
        "BKnvF9G5pG8",
    ]

    // MARK: - UI
    static let timerRingLineWidth: CGFloat = 12
    static let timerRingSize: CGFloat = 200
    static let cardCornerRadius: CGFloat = 16
    static let cardPadding: CGFloat = 20
}
