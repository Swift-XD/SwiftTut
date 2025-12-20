import ArgumentParser

/// A lightweight performance benchmark that demonstrates Swift's speed.
struct PerformanceShowoff: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "performance",
        abstract: "Run a quick performance benchmark"
    )

    @Argument(help: "Number of iterations to run")
    var iterations: Int = 10_000_000

    @Option(name: .shortAndLong, help: "Toggle verbose output of each operation")
    var verbose: Bool = false

    func run() throws {
        guard iterations > 0 else {
            throw ValidationError("iterations must be positive")
        }

        let start = Date()
        var sum = 0
        for _ in 0..<iterations {
            sum += 1
            if verbose {
                if sum % (iterations / 10) == 0 { print("Progress: \(sum) / \(iterations)") }
            }
        }
        let elapsed = Date().timeIntervalSince(start)
        print("Finished \(iterations) increments, sum=\(sum). Elapsed: \(String(format: "%.3f", elapsed)) sec")
    }
}

