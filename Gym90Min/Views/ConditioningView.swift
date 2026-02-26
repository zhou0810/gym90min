import SwiftUI

struct ConditioningView: View {
    @ObservedObject var viewModel: WorkoutViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Timer
                TimerDisplayView(
                    progress: viewModel.session.progress,
                    timeRemaining: viewModel.session.formattedTimeRemaining,
                    phase: .conditioning
                )
                .padding(.top, 10)

                // Pause/Resume button
                pauseResumeButton

                // Music indicator
                musicIndicator

                // Exercise sections by category
                ForEach(ExerciseCategory.allCases) { category in
                    if let exercises = viewModel.conditioningExercises[category], !exercises.isEmpty {
                        exerciseSection(category: category, exercises: exercises)
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .navigationTitle("Conditioning")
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
                .foregroundColor(.teal)
            Text("Calm Ambient Music")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 12)
        .background(Color.teal.opacity(0.1))
        .clipShape(Capsule())
    }

    private func exerciseSection(category: ExerciseCategory, exercises: [Exercise]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(category.displayName, systemImage: category.iconName)
                .font(.headline)
                .foregroundColor(.primary)

            ForEach(exercises) { exercise in
                NavigationLink(destination: ExerciseDetailView(exercise: exercise)) {
                    exerciseCard(exercise)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func exerciseCard(_ exercise: Exercise) -> some View {
        HStack(spacing: 12) {
            Image(systemName: exercise.imageName)
                .font(.title2)
                .foregroundColor(.teal)
                .frame(width: 44, height: 44)
                .background(Color.teal.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(exercise.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text("\(exercise.sets) sets x \(exercise.duration)s")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            if exercise.videoID != nil {
                Image(systemName: "play.circle.fill")
                    .font(.title3)
                    .foregroundColor(.teal)
            }

            Text(exercise.totalDuration)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.teal)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.teal.opacity(0.1))
                .clipShape(Capsule())
        }
        .padding(12)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    NavigationStack {
        ConditioningView(viewModel: WorkoutViewModel(mode: .conditioning))
    }
}
