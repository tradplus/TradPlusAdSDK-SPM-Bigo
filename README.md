# TradPlus Bigo Adapter Swift Package

Swift Package Manager support for the TradPlus Bigo adapter (15.20.1).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-Bigo.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Bigo.git", exact: "15.20.1")
```

Third-party dependency: BigoADS SDK `6.2.0`. Minimum iOS 12; Xcode 15 or later.

## Notes

- Package `15.20.1` uses the unchanged adapter binary from `15.20.0`. The adapter reports version `15.20.0`.
- This package automatically resolves `TradPlusAdSDK` 15.20.1.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.
