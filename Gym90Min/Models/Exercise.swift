import Foundation

enum ExerciseCategory: String, Codable, CaseIterable, Identifiable {
    case conditioning
    case hipWork
    case coreWork

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .conditioning: return "Conditioning"
        case .hipWork: return "Hip Work"
        case .coreWork: return "Core Work"
        }
    }

    var iconName: String {
        switch self {
        case .conditioning: return "figure.walk"
        case .hipWork: return "figure.flexibility"
        case .coreWork: return "figure.core.training"
        }
    }
}

struct Exercise: Identifiable, Codable {
    let id: UUID
    let name: String
    let category: ExerciseCategory
    let imageName: String
    let description: String
    let duration: Int // seconds per set
    let sets: Int

    var totalDuration: String {
        let total = duration * sets
        if total >= 60 {
            return "\(total / 60)m \(total % 60)s"
        }
        return "\(total)s"
    }

    static func loadFromJSON() -> [Exercise] {
        guard let url = Bundle.main.url(forResource: "exercises", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let exercises = try? JSONDecoder().decode([Exercise].self, from: data) else {
            return sampleExercises
        }
        return exercises
    }

    static let sampleExercises: [Exercise] = [
        Exercise(id: UUID(), name: "Jumping Jacks", category: .conditioning,
                 imageName: "figure.jumprope", description: "Full body warm-up exercise. Stand with feet together, jump while spreading arms and legs, then return.", duration: 30, sets: 3),
        Exercise(id: UUID(), name: "Burpees", category: .conditioning,
                 imageName: "figure.highintensity.intervaltraining", description: "Drop to push-up position, perform a push-up, jump feet forward, and leap up with arms overhead.", duration: 30, sets: 3),
        Exercise(id: UUID(), name: "Hip Circles", category: .hipWork,
                 imageName: "figure.flexibility", description: "Stand on one leg and rotate the other leg in large circles. Switch directions after 15 seconds.", duration: 30, sets: 2),
        Exercise(id: UUID(), name: "Clamshells", category: .hipWork,
                 imageName: "figure.pilates", description: "Lie on your side with knees bent. Keep feet together and lift the top knee. Slowly lower back down.", duration: 30, sets: 3),
        Exercise(id: UUID(), name: "Plank Hold", category: .coreWork,
                 imageName: "figure.core.training", description: "Hold a forearm plank position with body in a straight line from head to heels. Engage your core.", duration: 45, sets: 3),
        Exercise(id: UUID(), name: "Dead Bug", category: .coreWork,
                 imageName: "figure.core.training", description: "Lie on back with arms up and knees at 90 degrees. Extend opposite arm and leg while keeping back flat.", duration: 30, sets: 3),
    ]
}
