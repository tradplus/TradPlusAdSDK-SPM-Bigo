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
            .exact("15.20.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Bigo/releases/download/15.20.0/TPBigoAdapter-15.20.0.xcframework.zip",
            checksum: "95d01b564fff3db86526d7763c0b5dd7f54b7dfd2913553dc7fca5293892c75d"
        ),
    ]
)
