import SwiftUI

struct WorkoutContainerView: View {
    let mode: WorkoutMode
    var autoStart: Bool = false
    @StateObject private var viewModel: WorkoutViewModel
    @Environment(\.dismiss) private var dismiss

    init(mode: WorkoutMode, autoStart: Bool = false) {
        self.mode = mode
        self.autoStart = autoStart
        _viewModel = StateObject(wrappedValue: WorkoutViewModel(mode: mode))
    }

    var body: some View {
        ZStack {
            if viewModel.session.isComplete {
                completionView
            } else if !viewModel.session.isActive {
                readyView
            } else {
                phaseView
            }
        }
        .onAppear {
            if autoStart && !viewModel.session.isActive && !viewModel.session.isComplete {
                viewModel.start()
            }
        }
        .navigationBarBackButtonHidden(viewModel.session.isActive)
        .toolbar {
            if viewModel.session.isActive {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("End Workout") {
                        viewModel.stop()
                    }
                    .foregroundColor(.red)
                }
            }
        }
    }

    @ViewBuilder
    private var phaseView: some View {
        switch viewModel.session.currentPhase {
        case .conditioning:
            ConditioningView(viewModel: viewModel)
        case .running:
            RunningView(viewModel: viewModel)
        }
    }

    private var readyView: some View {
        VStack(spacing: 30) {
            Image(systemName: viewModel.session.currentPhase.iconName)
                .font(.system(size: 60))
                .foregroundStyle(.teal)

            VStack(spacing: 8) {
                Text("Ready to Start")
                    .font(.title)
                    .fontWeight(.bold)

                Text(modeDescription)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Button {
                viewModel.start()
            } label: {
                Label("Start Workout", systemImage: "play.fill")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.teal)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 40)
        }
    }

    private var completionView: some View {
        VStack(spacing: 30) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            Text("Workout Complete!")
                .font(.title)
                .fontWeight(.bold)

            Text("Great job finishing your \(modeTitle) session!")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Button {
                dismiss()
            } label: {
                Text("Done")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 40)
        }
    }

    private var modeTitle: String {
        switch mode {
        case .full: return "Full Workout"
        case .conditioning: return "Conditioning"
        case .running: return "Running"
        }
    }

    private var modeDescription: String {
        switch mode {
        case .full:
            return "30 minutes of conditioning followed by 60 minutes of running"
        case .conditioning:
            return "30 minutes of conditioning exercises with meditative music"
        case .running:
            return "60 minutes of running with upbeat music and scenic videos"
        }
    }
}

#Preview {
    NavigationStack {
        WorkoutContainerView(mode: .full)
    }
}
