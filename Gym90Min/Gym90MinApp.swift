import SwiftUI

@main
struct Gym90MinApp: App {
    @State private var autoStartMode: WorkoutMode?

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                if let mode = autoStartMode {
                    WorkoutContainerView(mode: mode, autoStart: true)
                } else {
                    HomeView()
                }
            }
            .onOpenURL { url in
                // gym90min://start?mode=full|conditioning|running
                if url.host == "start" {
                    let mode = URLComponents(url: url, resolvingAgainstBaseURL: false)?
                        .queryItems?.first(where: { $0.name == "mode" })?.value
                    switch mode {
                    case "full": autoStartMode = .full
                    case "conditioning": autoStartMode = .conditioning
                    case "running": autoStartMode = .running
                    default: break
                    }
                } else if url.host == "home" {
                    autoStartMode = nil
                }
            }
        }
    }
}
