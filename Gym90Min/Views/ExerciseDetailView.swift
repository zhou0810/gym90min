import SwiftUI

struct ExerciseDetailView: View {
    let exercise: Exercise

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Exercise icon
                Image(systemName: exercise.imageName)
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .frame(width: 120, height: 120)
                    .background(
                        LinearGradient(
                            colors: categoryColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .shadow(color: categoryColors.first?.opacity(0.3) ?? .clear, radius: 10, y: 5)
                    .padding(.top, 20)

                // Name and category
                VStack(spacing: 6) {
                    Text(exercise.name)
                        .font(.title)
                        .fontWeight(.bold)

                    Text(exercise.category.displayName)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color(.systemGray5))
                        .clipShape(Capsule())
                }

                // Stats
                HStack(spacing: 30) {
                    statItem(value: "\(exercise.sets)", label: "Sets")
                    statItem(value: "\(exercise.duration)s", label: "Per Set")
                    statItem(value: exercise.totalDuration, label: "Total")
                }
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 14))

                // Video instruction
                if let videoID = exercise.videoID {
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Video Instruction", systemImage: "play.rectangle.fill")
                            .font(.headline)

                        Button {
                            if let url = URL(string: "https://www.youtube.com/watch?v=\(videoID)") {
                                UIApplication.shared.open(url)
                            }
                        } label: {
                            ZStack {
                                AsyncImage(url: URL(string: "https://img.youtube.com/vi/\(videoID)/hqdefault.jpg")) { image in
                                    image
                                        .resizable()
                                        .aspectRatio(16/9, contentMode: .fit)
                                } placeholder: {
                                    Rectangle()
                                        .fill(Color.black)
                                        .aspectRatio(16/9, contentMode: .fit)
                                        .overlay(ProgressView().tint(.white))
                                }

                                // Play button overlay
                                Circle()
                                    .fill(.black.opacity(0.6))
                                    .frame(width: 60, height: 60)
                                    .overlay(
                                        Image(systemName: "play.fill")
                                            .font(.title2)
                                            .foregroundColor(.white)
                                            .offset(x: 2)
                                    )
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                        Text("Tap to watch on YouTube")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                // Description
                VStack(alignment: .leading, spacing: 8) {
                    Text("How to Perform")
                        .font(.headline)

                    Text(exercise.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineSpacing(4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .navigationTitle(exercise.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func statItem(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.teal)

            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var categoryColors: [Color] {
        switch exercise.category {
        case .conditioning: return [.teal, .blue]
        case .hipWork: return [.purple, .pink]
        case .coreWork: return [.orange, .red]
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseDetailView(exercise: Exercise.sampleExercises[0])
    }
}
