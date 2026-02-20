import SwiftUI

struct ExerciseGalleryView: View {
    let exercises = Exercise.loadFromJSON()
    @State private var selectedCategory: ExerciseCategory?

    private var filteredExercises: [Exercise] {
        if let category = selectedCategory {
            return exercises.filter { $0.category == category }
        }
        return exercises
    }

    private var groupedExercises: [ExerciseCategory: [Exercise]] {
        Dictionary(grouping: filteredExercises, by: \.category)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Category filter
                categoryFilter

                // Exercise list
                ForEach(ExerciseCategory.allCases) { category in
                    if let exercises = groupedExercises[category], !exercises.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Label(category.displayName, systemImage: category.iconName)
                                .font(.title3)
                                .fontWeight(.semibold)

                            ForEach(exercises) { exercise in
                                NavigationLink(destination: ExerciseDetailView(exercise: exercise)) {
                                    exerciseRow(exercise)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .navigationTitle("Exercise Gallery")
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                filterChip(title: "All", isSelected: selectedCategory == nil) {
                    selectedCategory = nil
                }

                ForEach(ExerciseCategory.allCases) { category in
                    filterChip(
                        title: category.displayName,
                        isSelected: selectedCategory == category
                    ) {
                        selectedCategory = category
                    }
                }
            }
        }
    }

    private func filterChip(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundColor(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.teal : Color(.systemGray5))
                .clipShape(Capsule())
        }
    }

    private func exerciseRow(_ exercise: Exercise) -> some View {
        HStack(spacing: 14) {
            Image(systemName: exercise.imageName)
                .font(.title2)
                .foregroundColor(.teal)
                .frame(width: 50, height: 50)
                .background(Color.teal.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(exercise.name)
                    .font(.headline)

                Text(exercise.category.displayName)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(exercise.sets) sets")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(exercise.totalDuration)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.teal)
            }

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(14)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    NavigationStack {
        ExerciseGalleryView()
    }
}
