# TradPlus Bigo Adapter Swift Package

Swift Package Manager support for the TradPlus Bigo adapter (15.21.0).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-Bigo.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Bigo.git", .upToNextMinor(from: "15.21.0"))
```

Third-party dependency: BigoADS SDK `6.2.0`. Minimum iOS 12; Xcode 15 or later.

## Notes

- In Xcode, select **Up to Next Minor Version** starting at `15.21.0` for this adapter and the main SDK.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.
