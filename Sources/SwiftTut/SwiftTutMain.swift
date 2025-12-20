import ArgumentParser

/// Root command for the SwiftTut CLI. It aggregates sub‑commands.
struct SwiftTut: ParsableCommand {
    import ArgumentParser

    /// Root command for the SwiftTut CLI. It aggregates sub‑commands.
    struct SwiftTut: ParsableCommand {
        static let configuration = CommandConfiguration(
                commandName: "SwiftTut",
                abstract: "A minimal Swift CLI tool built with swift‑argument‑parser",
                subcommands: [Commands.DemoCommand.self, Commands.PerformanceShowoff.self]
        )
    }
}
