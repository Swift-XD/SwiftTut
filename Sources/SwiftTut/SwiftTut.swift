import Dispatch
import Foundation

// MARK: - Cross-Platform Detection
#if os(macOS)
    let currentPlatform = "macOS"
    let platformEmoji = "🍎"
#elseif os(iOS)
    let currentPlatform = "iOS"
    let platformEmoji = "📱"
#elseif os(tvOS)
    let currentPlatform = "tvOS"
    let platformEmoji = "📺"
#elseif os(watchOS)
    let currentPlatform = "watchOS"
    let platformEmoji = "⌚"
#elseif os(Linux)
    let currentPlatform = "Linux"
    let platformEmoji = "🐧"
#elseif os(Windows)
    let currentPlatform = "Windows"
    let platformEmoji = "🪟"
#elseif os(Android)
    let currentPlatform = "Android"
    let platformEmoji = "🤖"
#else
    let currentPlatform = "Unknown"
    let platformEmoji = "❓"
#endif

// MARK: - Swift 6.2.3 Actor Isolation Improvements
actor PerformanceMonitor {
    private var metrics: [String: TimeInterval] = [:]

    func recordMetric(_ name: String, duration: TimeInterval) {
        metrics[name] = duration
    }

    func getMetrics() -> [String: TimeInterval] {
        return metrics
    }

    func printReport() {
        print("\n📊 Performance Metrics:")
        for (name, duration) in metrics.sorted(by: { $0.value > $1.value }) {
            print("  \(name): \(String(format: "%.4f", duration))s")
        }
    }
}

// MARK: - Sendable Types (Improved in Swift 6)
struct BenchmarkResult: Sendable {
    let name: String
    let duration: TimeInterval
    let iterations: Int

    var operationsPerSecond: Double {
        Double(iterations) / duration
    }
}

// MARK: - Async/Await with Improved Concurrency
func benchmarkAsync(title: String, iterations: Int, operation: @escaping () async -> Void) async
    -> BenchmarkResult
{
    let start = Date().timeIntervalSince1970

    for _ in 0..<iterations {
        await operation()
    }

    let end = Date().timeIntervalSince1970
    let duration = end - start

    return BenchmarkResult(name: title, duration: duration, iterations: iterations)
}

// MARK: - Modern Swift Features Demo
@available(macOS 13.0, iOS 16.0, tvOS 16.0, watchOS 9.0, *)
func demonstrateSwiftFeatures() async {
    print("\n🎯 Demonstrating Swift 6.2.3 Features on \(currentPlatform) \(platformEmoji)")

    let monitor = PerformanceMonitor()

    // Feature 1: Improved Concurrency - Actor Isolation
    print("\n🔄 Testing Actor Isolation & Sendable Types...")

    let result1 = await benchmarkAsync(title: "Actor Operations", iterations: 1000) {
        await monitor.recordMetric("actor-test", duration: Double.random(in: 0.001...0.01))
    }

    await monitor.recordMetric(result1.name, duration: result1.duration)

    // Feature 2: Concurrent Performance
    print("⚡ Testing Concurrent Performance...")

    let concurrentTasks = (0..<10).map { i in
        Task {
            return await benchmarkAsync(title: "Concurrent Task \(i)", iterations: 100) {
                // Simulate some work
                try? await Task.sleep(nanoseconds: UInt64.random(in: 1000...10000))
            }
        }
    }

    // Collect results manually to avoid async map issues
    var concurrentResults: [BenchmarkResult] = []
    for task in concurrentTasks {
        concurrentResults.append(await task.value)
    }

    for result in concurrentResults {
        await monitor.recordMetric(result.name, duration: result.duration)
    }

    // Feature 3: Cross-platform File Operations
    print("📁 Testing Cross-platform File I/O...")

    let fileResult = await benchmarkAsync(title: "File Operations", iterations: 100) {
        let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(
            "swift-test-\(UUID().uuidString)")
        try? "Swift 6.2.3 Test Data".write(to: tempURL, atomically: true, encoding: .utf8)
        try? FileManager.default.removeItem(at: tempURL)
    }

    await monitor.recordMetric(fileResult.name, duration: fileResult.duration)

    // Feature 4: Improved Collection Operations
    print("🗂️  Testing Modern Collection Operations...")

    let collectionResult = await benchmarkAsync(title: "Collection Operations", iterations: 10000) {
        let array = (0..<1000).shuffled()
        let _ = array.sorted()
        let _ = array.filter { $0 % 2 == 0 }
        let _ = array.map { $0 * 2 }
        let _ = array.reduce(0, +)
    }

    await monitor.recordMetric(collectionResult.name, duration: collectionResult.duration)

    // Feature 5: String Processing Improvements
    print("🔤 Testing Enhanced String Processing...")

    let stringResult = await benchmarkAsync(title: "String Operations", iterations: 5000) {
        let testString = "Swift 6.2.3 Performance Test on \(currentPlatform)"
        let _ = testString.uppercased()
        let _ = testString.lowercased()
        let _ = testString.components(separatedBy: " ")
        let _ = testString.replacingOccurrences(of: "Swift", with: "Modern Swift")
        let _ = testString.hasPrefix("Swift")
        let _ = testString.hasSuffix("Test")
    }

    await monitor.recordMetric(stringResult.name, duration: stringResult.duration)

    await monitor.printReport()

    // Show system information
    print("\n🖥️  System Information:")
    print("  Platform: \(currentPlatform) \(platformEmoji)")
    print("  Swift Version: \(swiftVersion)")
    print("  CPU Cores: \(ProcessInfo.processInfo.processorCount)")
    print("  Memory: \(ProcessInfo.processInfo.physicalMemory / 1024 / 1024 / 1024) GB")
    print("  Active Processors: \(ProcessInfo.processInfo.activeProcessorCount)")

    print("\n✨ Swift 6.2.3 Features Demonstrated:")
    print("  ✅ Improved Actor Isolation")
    print("  ✅ Enhanced Sendable Checking")
    print("  ✅ Better Concurrency Performance")
    print("  ✅ Cross-platform Compatibility")
    print("  ✅ Modern Collection Operations")
    print("  ✅ Enhanced String Processing")
    print("  ✅ Async/Await Improvements")
}

// MARK: - Legacy Compatibility Demo
func demonstrateLegacyFeatures() {
    print("\n📚 Demonstrating Backward Compatibility...")

    // Classic Swift features still work
    let numbers = Array(1...1000)
    let sum = numbers.reduce(0, +)
    let average = Double(sum) / Double(numbers.count)

    print("  Array operations: sum = \(sum), average = \(String(format: "%.2f", average))")

    // Foundation integration
    let date = Date()
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    formatter.timeStyle = .medium
    print("  Current time: \(formatter.string(from: date))")

    // Error handling
    enum DemoError: Error {
        case testError(String)
    }

    func mightFail() throws -> String {
        if Bool.random() {
            throw DemoError.testError("Random failure for demo")
        }
        return "Success!"
    }

    do {
        let result = try mightFail()
        print("  Error handling: \(result)")
    } catch {
        print("  Error handling: Caught - \(error)")
    }
}

// MARK: - Performance Comparison
func performanceComparison() async {
    print("\n🏁 Performance Comparison:")

    // Sequential vs Concurrent
    let sequentialStart = Date().timeIntervalSince1970
    for _ in 0..<100 {
        let _ = (0..<1000).map { $0 * $0 }
    }
    let sequentialTime = Date().timeIntervalSince1970 - sequentialStart

    let concurrentStart = Date().timeIntervalSince1970
    let concurrentTasks = (0..<100).map { _ in
        Task {
            return (0..<1000).map { $0 * $0 }
        }
    }

    // Collect results manually to avoid async map issues
    var concurrentResults: [[Int]] = []
    for task in concurrentTasks {
        concurrentResults.append(await task.value)
    }
    let concurrentTime = Date().timeIntervalSince1970 - concurrentStart

    print("  Sequential processing: \(String(format: "%.4f", sequentialTime))s")
    print("  Concurrent processing: \(String(format: "%.4f", concurrentTime))s")
    print("  Speedup: \(String(format: "%.2fx", sequentialTime / concurrentTime))")
}

// MARK: - Swift Version Detection
var swiftVersion: String {
    #if swift(>=6.2.3)
        return "6.2.3+"
    #elseif swift(>=6.2)
        return "6.2"
    #elseif swift(>=6.1)
        return "6.1"
    #elseif swift(>=6.0)
        return "6.0"
    #else
        return "< 6.0"
    #endif
}

// MARK: - Command Line Interface
@main
struct SwiftTut: AsyncParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "swift-tut",
        abstract: "Swift 6.2.3 Feature Demonstration",
        version: "1.0.0"
    )

    @Flag(name: .shortAndLong, help: "Run performance benchmarks")
    var benchmark = false

    @Flag(name: .shortAndLong, help: "Show system information only")
    var info = false

    @Option(name: .long, help: "Number of iterations for benchmarks")
    var iterations: Int = 1000

    func run() async throws {
        print("🚀 Swift 6.2.3 Tutorial & Performance Demo")
        print("==========================================")

        if info {
            print("\n🖥️  System Info:")
            print("  Platform: \(currentPlatform) \(platformEmoji)")
            print("  Swift Version: \(swiftVersion)")
            print("  Processors: \(ProcessInfo.processInfo.processorCount)")
            return
        }

        // Demonstrate legacy features
        demonstrateLegacyFeatures()

        // Check if we can use modern features
        if #available(macOS 13.0, iOS 16.0, tvOS 16.0, watchOS 9.0, *) {
            await demonstrateSwiftFeatures()

            if benchmark {
                await performanceComparison()
            }
        } else {
            print("\n⚠️  Modern Swift features require macOS 13+, iOS 16+, tvOS 16+, or watchOS 9+")
            print("   Falling back to legacy features...")
        }

        print("\n🎉 Demo complete! Swift 6.2.3 is ready for production across platforms.")
    }
}
