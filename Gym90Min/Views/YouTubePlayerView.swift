import SwiftUI
import WebKit

struct YouTubePlayerView: UIViewRepresentable {
    let videoID: String

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.isOpaque = false
        webView.backgroundColor = .black
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        // Only reload if video ID changed
        if context.coordinator.currentVideoID != videoID {
            context.coordinator.currentVideoID = videoID
            loadVideo(in: webView)
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    private func loadVideo(in webView: WKWebView) {
        guard let url = URL(string: "https://www.youtube.com/embed/\(videoID)?playsinline=1&rel=0&modestbranding=1") else { return }
        webView.load(URLRequest(url: url))
    }

    class Coordinator {
        var currentVideoID: String?
    }
}

#Preview {
    YouTubePlayerView(videoID: "TG1pRNm3IT0")
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 12))
}
