import SwiftUI

struct TimerDisplayView: View {
    let progress: Double
    let timeRemaining: String
    let phase: WorkoutPhase

    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(lineWidth: AppConstants.timerRingLineWidth)
                .opacity(0.15)
                .foregroundColor(ringColor)

            // Progress ring
            Circle()
                .trim(from: 0.0, to: CGFloat(min(progress, 1.0)))
                .stroke(style: StrokeStyle(
                    lineWidth: AppConstants.timerRingLineWidth,
                    lineCap: .round,
                    lineJoin: .round
                ))
                .foregroundColor(ringColor)
                .rotationEffect(Angle(degrees: -90))
                .animation(.linear(duration: 1), value: progress)

            // Time text
            VStack(spacing: 4) {
                Text(timeRemaining)
                    .font(.system(size: 48, weight: .bold, design: .monospaced))
                    .foregroundColor(.primary)

                Text(phase.displayName)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .frame(width: AppConstants.timerRingSize, height: AppConstants.timerRingSize)
    }

    private var ringColor: Color {
        switch phase {
        case .conditioning: return .teal
        case .running: return .orange
        }
    }
}

#Preview {
    VStack(spacing: 40) {
        TimerDisplayView(progress: 0.65, timeRemaining: "18:30", phase: .conditioning)
        TimerDisplayView(progress: 0.3, timeRemaining: "42:00", phase: .running)
    }
}
