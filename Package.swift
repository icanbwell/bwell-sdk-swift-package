// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "BWellSDK",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "BWellSDK",
            targets: ["BWellSDK"]
        ),
        .library(
            name: "BWellHealthSync",
            targets: ["BWellHealthSync", "BWellSDK"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "BWellSDK",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261216.123126-775/BWellSDK-1.7.3-20261216.123126-775.xcframework.zip",
            checksum: "e2f4d93072d278e921c304aed64c18ef639b59b4d8bb1a4c5296c3a6d0928e20"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261216.123126-775/BWellHealthSync-1.7.3-20261216.123126-775.xcframework.zip",
            checksum: "a73626186e5eb3ec0f2c0606c965ce71ff35d42d8f565f8fdc9e2ebacf24a03a"
        )
    ]
)
