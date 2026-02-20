import Foundation

struct YouTubeVideo: Identifiable, Hashable {
    let id: String // YouTube video ID
    let title: String

    var thumbnailURL: URL? {
        URL(string: "https://img.youtube.com/vi/\(id)/mqdefault.jpg")
    }

    var embedURL: URL? {
        URL(string: "https://www.youtube.com/embed/\(id)?autoplay=1&loop=1&playlist=\(id)&playsinline=1&controls=1&mute=1")
    }

    static let scenicVideos: [YouTubeVideo] = [
        YouTubeVideo(id: "DQBCdbV2Enc", title: "Mountain Run with Music"),
        YouTubeVideo(id: "KiEN4HxM4ic", title: "New Zealand Blue Pools 4K"),
        YouTubeVideo(id: "7ZMUtQg7Qwg", title: "Scenic 4K Run 60 Min"),
        YouTubeVideo(id: "BKnvF9G5pG8", title: "Forest Trail Run 4K"),
    ]
}
