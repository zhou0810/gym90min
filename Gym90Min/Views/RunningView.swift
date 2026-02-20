import SwiftUI

struct RunningView: View {
    @ObservedObject var viewModel: WorkoutViewModel
    @State private var selectedVideo = YouTubeVideo.scenicVideos[0]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Timer
                TimerDisplayView(
                    progress: viewModel.session.progress,
                    timeRemaining: viewModel.session.formattedTimeRemaining,
                    phase: .running
                )
                .padding(.top, 10)

                // Pause/Resume button
                pauseResumeButton

                // Music indicator
                musicIndicator

                // YouTube player
                VStack(alignment: .leading, spacing: 8) {
                    Text("Scenic Run")
                        .font(.headline)

                    YouTubePlayerView(videoID: selectedVideo.id)
                        .frame(height: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .shadow(radius: 4)

                    Text(selectedVideo.title)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                // Video picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("Choose Scene")
                        .font(.headline)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(YouTubeVideo.scenicVideos) { video in
                                videoThumbnail(video)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .navigationTitle("Running")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var pauseResumeButton: some View {
        Button {
            viewModel.togglePause()
        } label: {
            Label(
                viewModel.session.isPaused ? "Resume" : "Pause",
                systemImage: viewModel.session.isPaused ? "play.fill" : "pause.fill"
            )
            .font(.headline)
            .foregroundColor(.white)
            .frame(width: 160, height: 44)
            .background(viewModel.session.isPaused ? Color.green : Color.orange)
            .clipShape(Capsule())
        }
    }

    private var musicIndicator: some View {
        HStack(spacing: 8) {
            Image(systemName: "music.note")
                .foregroundColor(.orange)
            Text("Upbeat Running Music")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 12)
        .background(Color.orange.opacity(0.1))
        .clipShape(Capsule())
    }

    private func videoThumbnail(_ video: YouTubeVideo) -> some View {
        Button {
            selectedVideo = video
        } label: {
            VStack(spacing: 4) {
                AsyncImage(url: video.thumbnailURL) { image in
                    image
                        .resizable()
                        .aspectRatio(16/9, contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .aspectRatio(16/9, contentMode: .fill)
                        .overlay {
                            Image(systemName: "play.rectangle")
                                .foregroundColor(.gray)
                        }
                }
                .frame(width: 140, height: 80)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(selectedVideo.id == video.id ? Color.orange : Color.clear, lineWidth: 3)
                )

                Text(video.title)
                    .font(.caption2)
                    .foregroundColor(.primary)
                    .lineLimit(1)
            }
            .frame(width: 140)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        RunningView(viewModel: WorkoutViewModel(mode: .running))
    }
}
