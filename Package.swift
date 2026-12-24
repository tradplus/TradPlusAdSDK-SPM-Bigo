// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "TradPlusBigoAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusBigoAdapter",
            targets: ["TradPlusBigoAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .upToNextMinor(from: "15.21.0")
        ),
        .package(
            url: "https://github.com/bigo-ads/BigoADS-Swift-Package.git",
            .exact("6.2.0")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusBigoAdapter",
            dependencies: [
                .target(name: "TPBigoAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "BigoADS", package: "BigoADS-Swift-Package"),
            ],
            path: ".",
            sources: ["Sources/TradPlusBigoAdapter/TradPlusBigoAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPBigoAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Bigo/releases/download/15.21.0/TPBigoAdapter-15.21.0.xcframework.zip",
            checksum: "eb424e70d6a8b93a6c8b9cdae3a4b8833f439accf2a892206d7e754a43f2140a"
        ),
    ]
)
