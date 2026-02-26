import SwiftUI

enum DeepLink {
    case workout(WorkoutMode)
    case exerciseGallery
    case exerciseDetail(Exercise)
}

@main
struct Gym90MinApp: App {
    @State private var deepLink: DeepLink?

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                switch deepLink {
                case .workout(let mode):
                    WorkoutContainerView(mode: mode, autoStart: true)
                case .exerciseGallery:
                    ExerciseGalleryView()
                case .exerciseDetail(let exercise):
                    ExerciseDetailView(exercise: exercise)
                case nil:
                    HomeView()
                }
            }
            .onOpenURL { url in
                // gym90min://start?mode=full|conditioning|running
                // gym90min://exercises
                // gym90min://exercise?name=Dead%20Bug
                if url.host == "start" {
                    let mode = URLComponents(url: url, resolvingAgainstBaseURL: false)?
                        .queryItems?.first(where: { $0.name == "mode" })?.value
                    switch mode {
                    case "full": deepLink = .workout(.full)
                    case "conditioning": deepLink = .workout(.conditioning)
                    case "running": deepLink = .workout(.running)
                    default: break
                    }
                } else if url.host == "exercises" {
                    deepLink = .exerciseGallery
                } else if url.host == "exercise" {
                    let name = URLComponents(url: url, resolvingAgainstBaseURL: false)?
                        .queryItems?.first(where: { $0.name == "name" })?.value
                    if let name = name,
                       let exercise = Exercise.loadFromJSON().first(where: { $0.name == name }) {
                        deepLink = .exerciseDetail(exercise)
                    }
                } else if url.host == "home" {
                    deepLink = nil
                }
            }
        }
    }
}
