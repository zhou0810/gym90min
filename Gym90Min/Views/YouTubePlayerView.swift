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
        let html = """
        <!DOCTYPE html>
        <html>
        <head>
            <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
            <style>
                * { margin: 0; padding: 0; }
                html, body { width: 100%; height: 100%; background: #000; overflow: hidden; }
                #player { width: 100%; height: 100%; }
            </style>
        </head>
        <body>
            <div id="player"></div>
            <script src="https://www.youtube.com/iframe_api"></script>
            <script>
                var player;
                function onYouTubeIframeAPIReady() {
                    player = new YT.Player('player', {
                        videoId: '\(videoID)',
                        playerVars: {
                            autoplay: 1,
                            loop: 1,
                            playlist: '\(videoID)',
                            playsinline: 1,
                            controls: 1,
                            mute: 1,
                            rel: 0,
                            modestbranding: 1
                        },
                        events: {
                            onReady: function(e) { e.target.playVideo(); }
                        }
                    });
                }
            </script>
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: URL(string: "https://www.youtube.com"))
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
