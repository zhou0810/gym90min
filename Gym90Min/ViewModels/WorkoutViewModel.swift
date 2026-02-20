import Foundation
import Combine

final class WorkoutViewModel: ObservableObject {
    @Published var session: WorkoutSession
    @Published var exercises: [Exercise] = []

    private var timerCancellable: AnyCancellable?
    private let audioManager = AudioManager.shared

    init(mode: WorkoutMode) {
        self.session = WorkoutSession(mode: mode)
        self.exercises = Exercise.loadFromJSON()
    }

    var conditioningExercises: [ExerciseCategory: [Exercise]] {
        Dictionary(grouping: exercises, by: \.category)
    }

    // MARK: - Timer Control

    func start() {
        session.isActive = true
        session.isPaused = false
        session.elapsedSeconds = 0

        startTimer()
        startMusic(for: session.currentPhase)
    }

    func pause() {
        session.isPaused = true
        timerCancellable?.cancel()
        timerCancellable = nil
        audioManager.pause()
    }

    func resume() {
        session.isPaused = false
        startTimer()
        audioManager.resume()
    }

    func stop() {
        session.isActive = false
        session.isPaused = false
        timerCancellable?.cancel()
        timerCancellable = nil
        audioManager.stop()
    }

    func togglePause() {
        if session.isPaused {
            resume()
        } else {
            pause()
        }
    }

    private func startTimer() {
        timerCancellable = Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }

    private func tick() {
        guard session.isActive, !session.isPaused else { return }

        session.elapsedSeconds += 1

        if session.isPhaseComplete {
            handlePhaseComplete()
        }
    }

    // MARK: - Phase Transition

    private func handlePhaseComplete() {
        switch session.mode {
        case .full:
            if session.currentPhase == .conditioning {
                // Transition to running phase
                session.currentPhase = .running
                session.elapsedSeconds = 0
                audioManager.crossfade(to: session.currentPhase.musicFileName)
            } else {
                // Running complete -> workout done
                completeWorkout()
            }
        case .conditioning, .running:
            // Single phase mode -> done
            completeWorkout()
        }
    }

    private func completeWorkout() {
        timerCancellable?.cancel()
        timerCancellable = nil
        session.isActive = false
        session.isComplete = true
        audioManager.stop()
    }

    // MARK: - Music

    private func startMusic(for phase: WorkoutPhase) {
        audioManager.play(fileName: phase.musicFileName)
    }
}
