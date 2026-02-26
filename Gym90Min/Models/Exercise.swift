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
    var videoID: String? // YouTube video ID for instruction video

    enum CodingKeys: String, CodingKey {
        case id, name, category, imageName, description, duration, sets, videoID
    }

    init(id: UUID, name: String, category: ExerciseCategory, imageName: String, description: String, duration: Int, sets: Int, videoID: String? = nil) {
        self.id = id
        self.name = name
        self.category = category
        self.imageName = imageName
        self.description = description
        self.duration = duration
        self.sets = sets
        self.videoID = videoID
    }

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
        Exercise(id: UUID(), name: "Brace March", category: .conditioning,
                 imageName: "figure.walk", description: "Lie on your back with knees bent. Brace your core and slowly march by lifting one knee at a time while maintaining a stable pelvis.", duration: 30, sets: 3, videoID: "TMwrdWspnPw"),
        Exercise(id: UUID(), name: "Brace Bent Knee Fallout", category: .conditioning,
                 imageName: "figure.pilates", description: "Lie on your back with knees bent. Brace your core and slowly let one knee fall out to the side, then return. Keep pelvis stable throughout.", duration: 30, sets: 3, videoID: "IUjqLwlhc0g"),
        Exercise(id: UUID(), name: "Supine Straight Leg Raise - Left", category: .conditioning,
                 imageName: "figure.strengthtraining.functional", description: "Lie on your back with legs straight. Brace your core and slowly raise the left leg to about 60 degrees, then lower with control.", duration: 30, sets: 3, videoID: "Ka19yzAlIGY"),
        Exercise(id: UUID(), name: "Supine Straight Leg Raise - Right", category: .conditioning,
                 imageName: "figure.strengthtraining.functional", description: "Lie on your back with legs straight. Brace your core and slowly raise the right leg to about 60 degrees, then lower with control.", duration: 30, sets: 3, videoID: "Ka19yzAlIGY"),
        Exercise(id: UUID(), name: "Sidelying Hip Abduction", category: .hipWork,
                 imageName: "figure.pilates", description: "Lie on your side with legs straight. Slowly lift the top leg toward the ceiling, keeping toes pointed forward. Lower with control.", duration: 30, sets: 3, videoID: "EwBJKBa4PKU"),
        Exercise(id: UUID(), name: "Prone Hip Extension", category: .hipWork,
                 imageName: "figure.flexibility", description: "Lie face down. Keeping the leg straight, squeeze your glute and lift one leg off the floor. Lower slowly and alternate.", duration: 30, sets: 3, videoID: "kxmIfSC9aUk"),
        Exercise(id: UUID(), name: "Bridge", category: .hipWork,
                 imageName: "figure.core.training", description: "Lie on your back with knees bent and feet flat. Squeeze your glutes and lift your hips toward the ceiling. Hold briefly at the top, then lower.", duration: 30, sets: 3, videoID: "ytvP0oUDKYw"),
        Exercise(id: UUID(), name: "Ankle Resisted Lateral Band Walk", category: .hipWork,
                 imageName: "figure.walk", description: "Place a resistance band around your ankles. Stand in a mini-squat and take small steps sideways, keeping tension on the band throughout.", duration: 45, sets: 3, videoID: "H8jTfWZWAfs"),
        Exercise(id: UUID(), name: "Strap Hamstring Stretch", category: .coreWork,
                 imageName: "figure.flexibility", description: "Lie on your back and loop a strap around one foot. Keep the leg straight and gently pull it toward you until you feel a stretch in the hamstring. Hold and breathe.", duration: 30, sets: 3, videoID: "Il1L75v6gq0"),
        Exercise(id: UUID(), name: "Dead Bug", category: .coreWork,
                 imageName: "figure.core.training", description: "Lie on your back with arms extended toward the ceiling and knees bent at 90 degrees. Slowly extend the opposite arm and leg while keeping your lower back pressed flat. Return and alternate.", duration: 30, sets: 3, videoID: "CYhpfWWhQSA"),
        Exercise(id: UUID(), name: "Prone Press Up", category: .coreWork,
                 imageName: "figure.strengthtraining.functional", description: "Lie face down with hands by your shoulders. Press your upper body up while keeping hips on the floor, extending your lower back. Lower slowly.", duration: 30, sets: 3, videoID: "UqSP7ZrHxRE"),
    ]
}
