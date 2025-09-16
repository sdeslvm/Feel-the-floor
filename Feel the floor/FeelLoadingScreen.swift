import SwiftUI

// MARK: - Protocols for extensibility

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Modern Loading Overlay

struct FeelLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    @State private var animate = false
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        ZStack {
            // Modern gradient background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "#232526"),
                    Color(hex: "#414345"),
                    Color(hex: "#232526")
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()
                // Modern circular progress indicator
                ZStack {
                    Circle()
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(hex: "#00D4FF"),
                                    Color(hex: "#5B73FF"),
                                    Color(hex: "#9D50BB"),
                                    Color(hex: "#FF006E"),
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 10, lineCap: .round)
                        )
                        .opacity(0.18)
                        .frame(width: 90, height: 90)

                    Circle()
                        .trim(from: 0, to: CGFloat(progress))
                        .stroke(
                            AngularGradient(
                                gradient: Gradient(colors: [
                                    Color(hex: "#00D4FF"),
                                    Color(hex: "#5B73FF"),
                                    Color(hex: "#9D50BB"),
                                    Color(hex: "#FF006E"),
                                    Color(hex: "#00D4FF"),
                                ]),
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 10, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .frame(width: 90, height: 90)
                        .shadow(color: Color(hex: "#00D4FF").opacity(0.25), radius: 8, y: 2)
                        .animation(.easeInOut(duration: 0.5), value: progress)

                    // Percentage text
                    Text("\(progressPercentage)%")
                        .font(.system(size: 26, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(radius: 2)
                }
                .padding(.bottom, 12)

                // Loading text
                Text("Loading, please wait…")
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.92))
                    .padding(.horizontal, 24)
                    .multilineTextAlignment(.center)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

// MARK: - Minimal Background (not used, but protocol compliance)

struct FeelBackground: View, BackgroundProviding {
    func makeBackground() -> some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(hex: "#232526"),
                Color(hex: "#414345"),
                Color(hex: "#232526")
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    var body: some View {
        makeBackground()
    }
}

// MARK: - No progress bar, only circular indicator

struct FeelProgressBar: View {
    let value: Double
    var body: some View {
        // Not used in new design
        EmptyView()
    }
}

// MARK: - Preview

#Preview("Modern Loading") {
    FeelLoadingOverlay(progress: 0.42)
}
