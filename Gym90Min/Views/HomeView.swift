import SwiftUI

struct HomeView: View {
    @State private var selectedMode: WorkoutMode?
    @State private var showWorkout = false
    @State private var showExerciseGallery = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    headerSection

                    // Workout mode cards
                    workoutCard(
                        title: "Full Workout",
                        subtitle: "90 minutes",
                        description: "30 min conditioning + 60 min running",
                        icon: "figure.mixed.cardio",
                        gradient: [.teal, .blue],
                        mode: .full
                    )

                    workoutCard(
                        title: "Conditioning Only",
                        subtitle: "30 minutes",
                        description: "Exercises with meditative music",
                        icon: "figure.flexibility",
                        gradient: [.teal, .green],
                        mode: .conditioning
                    )

                    workoutCard(
                        title: "Running Only",
                        subtitle: "60 minutes",
                        description: "Upbeat music with scenic videos",
                        icon: "figure.run",
                        gradient: [.orange, .red],
                        mode: .running
                    )

                    // Exercise gallery link
                    Button {
                        showExerciseGallery = true
                    } label: {
                        HStack {
                            Image(systemName: "square.grid.2x2")
                                .font(.title2)
                            VStack(alignment: .leading) {
                                Text("Exercise Gallery")
                                    .font(.headline)
                                Text("Browse all exercises")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: AppConstants.cardCornerRadius))
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
            .navigationTitle("Gym 90 Min")
            .navigationDestination(isPresented: $showWorkout) {
                if let mode = selectedMode {
                    WorkoutContainerView(mode: mode)
                }
            }
            .navigationDestination(isPresented: $showExerciseGallery) {
                ExerciseGalleryView()
            }
        }
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Image(systemName: "dumbbell.fill")
                .font(.system(size: 50))
                .foregroundStyle(.linearGradient(
                    colors: [.teal, .blue],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))

            Text("Choose Your Workout")
                .font(.title2)
                .fontWeight(.semibold)
        }
        .padding(.top, 10)
        .padding(.bottom, 5)
    }

    private func workoutCard(
        title: String,
        subtitle: String,
        description: String,
        icon: String,
        gradient: [Color],
        mode: WorkoutMode
    ) -> some View {
        Button {
            selectedMode = mode
            showWorkout = true
        } label: {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 36))
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text(subtitle)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white.opacity(0.9))

                    Text(description)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }

                Spacer()

                Image(systemName: "play.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(AppConstants.cardPadding)
            .background(
                LinearGradient(
                    colors: gradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: AppConstants.cardCornerRadius))
            .shadow(color: gradient.first?.opacity(0.3) ?? .clear, radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

// Make WorkoutMode conform to Hashable for navigationDestination(item:)
extension WorkoutMode: Hashable {}

#Preview {
    HomeView()
}
