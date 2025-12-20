import Foundation

/// A simple ResultBuilder that concatenates strings.
@resultBuilder
public struct StringBuilder {
    public static func buildBlock(_ components: String...) -> String {
        components.joined(separator: "\n")
    }
}

/// Demonstrates a function using the `StringBuilder` ResultBuilder.
func buildMessage(@StringBuilder _ content: () -> String) -> String {
    "Result:\n\(content())"
}

// Example usage
let message = buildMessage {
    "Hello"
    "from"
    "Swift"
}
print(message)

