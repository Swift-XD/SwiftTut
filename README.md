# Swift Tutorial

This repository contains a minimal Swift CLI tool built with [swift‑argument‑parser](https://github.com/apple/swift-argument-parser). It is intended as a quick example of how to create a command‑line application with Swift and how to use the ArgumentParser library.

## Getting Started

### Prerequisites

* Swift **6.2** or later (recommended from the official distribution).
* A POSIX‑like environment (macOS/Linux).  Windows users should run the
  project under PowerShell or WSL.

The package is self‑contained; all dependencies are fetched automatically via
Swift Package Manager.

### Building

```bash
swift build
```

This compiles the `SwiftTut` executable and outputs it to `.build/debug/SwiftTut`.

### Running

```bash
swift run SwiftTut
```

You should see output similar to:

```
🍎 running on macOS
Current platform: macOS
Current time: Jan 10, 2026, 12:00 PM
```

## Performance Show‑off

The project ships a simple benchmark command to illustrate Swift's
execution speed.

```bash
swift run SwiftTut performance
```

You can control the number of iterations with the `--iterations`
parameter. For example, running with a huge count demonstrates how
Swift scales on large loops.

```
swift run SwiftTut performance --iterations 20000000
Finished 20000000 increments, sum=20000000. Elapsed: 0.456 sec
```

The tool demonstrates several features:

* Platform detection and emoji display.
* Basic arithmetic operations.
* Date and time formatting using `DateFormatter`.
* An example `enum` for error handling.

### Testing

The project currently has no tests. Once you add tests, run them with:

```bash
swift test
```

### Cleaning Up

You can clear the build artifacts with:

```bash
swift clean
```

## Cool new Swift features

Below are a few of the newest goodies that Swift 5.9+ & Swift 6.2 brings:

* **Result Builders** – a type‑safe way to compose domain‑specific
  outputs (shown in `ResultBuilderExample.swift`).
* **Async/await improvements** – structured concurrency helpers
  (`withTaskGroup`, `async let`, etc.).
* **Actors & isolation** – safer concurrent mutable state.
* **Property wrappers** – lightweight value‑transformation.
* **#if available** refinements – better compile‑time checks.
* **Macros** (experimental) – compile‑time code generation.
* **Build‑time plugins** – extend the Swift build system.

These are documented in the `docs/README.md` and used throughout the
project.

Feel free to fork this repository and add additional sub‑commands or
modify the existing one. The `ArgumentParser` library makes it easy to add
arguments/flags and sub‑commands by subclassing `ParsableCommand`.

### Swift Macros (Swift 5.9+)

If you are on Swift 5.9 or newer, you can experiment with the
experimental macro system. A simple `@log` macro could be used to print
entry/exit logs for functions:

```swift
@log
func compute() { … }
```

See the `docs/README.md` for a minimal example of defining a macro in a
Swift package.

### Build‑time Plugins

Swift Build plugin targets let you hook into the build process (e.g.
code‑generation, linting, or custom compile steps). Add a plugin by
defining a `plugin` target in the `Package.swift` file.

## License

This project is released under the MIT license.  See the included
[LICENSE](LICENSE) file for details.
