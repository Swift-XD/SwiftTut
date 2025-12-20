# Swift Tut Documentation

This repository uses **docs.swift.org** style comments for API
documentation.  The `swift-argument-parser` package itself generates
pretty CLI help, but for internal modules you can add standard
SwiftDoc comments starting with `///`.  The *SwiftDoc* generator can be
run locally with `swift format --markdown-docstring`.  For automated
documentation builds, you can add a simple `swift doc` script or
configure a CI job to publish the docs to a hosting service.

Below is a minimal example of a documented function:

```swift
/// Calculates the sum of numbers from `start` to `end`.
/// - Parameters:
///   - start: The starting integer (inclusive).
///   - end: The ending integer (inclusive).
/// - Returns: The arithmetic sum.
@inlinable
public func sumRange(_ start: Int, to end: Int) -> Int {
    return (start...end).reduce(0, +)
}
```

You can generate the documentation with:

```bash
swift build
swift build --build-path .build
swift package --build-path .build docc
```

The docs will be available in `./.build/documentation`. Check the
`docs.swift.org` reference for advanced syntax.
