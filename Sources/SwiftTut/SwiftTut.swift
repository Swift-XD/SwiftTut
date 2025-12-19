import ArgumentParser
import Configuration
import Foundation

@main
struct SwiftTut: AsyncParsableCommand {
    @Option(name: .short, help: "The name to say hello to.") var name: String = "Donald"

    mutating func run() async throws {
        print("Hello, \(name)!")
    }
}
