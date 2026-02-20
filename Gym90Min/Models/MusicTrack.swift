import Foundation

struct MusicTrack: Identifiable {
    let id = UUID()
    let fileName: String
    let displayName: String
    let fileExtension: String

    var fullFileName: String {
        "\(fileName).\(fileExtension)"
    }

    static let calmAmbient = MusicTrack(
        fileName: "calm-ambient",
        displayName: "Calm Ambient",
        fileExtension: "mp3"
    )

    static let upbeatRunning = MusicTrack(
        fileName: "upbeat-running",
        displayName: "Upbeat Running",
        fileExtension: "mp3"
    )
}
