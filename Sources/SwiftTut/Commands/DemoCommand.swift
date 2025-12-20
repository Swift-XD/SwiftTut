import ArgumentParser
import Foundation

/// The primary demo command. It prints platform information and a simple
/// arithmetic demo.
struct DemoCommand: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "demo",
        abstract: "Run built‑in demo showing platform and date"
    )

    func run() throws {
        // MARK: Cross‑Platform Detection
        #if os(macOS)
        let currentPlatform = "macOS"
        let platformEmoji = "🍎"
        #elseif os(iOS)
        let currentPlatform = "iOS"
        let platformEmoji = "📱"
        #elseif os(tvOS)
        let currentPlatform = "tvOS"
        let platformEmoji = "📺"
        #elseif os(Windows)
        let currentPlatform = "Windows"
        let platformEmoji = "🪟"
        #else
        let currentPlatform = "Unknown"
        let platformEmoji = "❓"
        #endif

        print("\(platformEmoji) running on \(currentPlatform)")
        print("Current platform: \(currentPlatform)")

        // MARK: Date & Time
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        print("Current time: \(formatter.string(from: date))")

        // MARK: Simple math demo
        let sum = (1...10).reduce(0, +)
        print("Demo math: sum 1…10 = \(sum)")

        // MARK: Error handling example
        enum DemoError: Error {
            case testError(String)
        }
        do {
            throw DemoError.testError("example error")
        } catch {
            print("Caught demo error: \(error)")
        }
    }
}

