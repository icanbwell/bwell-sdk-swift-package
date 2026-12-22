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
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261222.211337-788/BWellSDK-1.7.3-20261222.211337-788.xcframework.zip",
            checksum: "45502c1b4f966b5445e350a8db4177b03f76573fbb4d2e8c87f8840f23c940d0"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261222.211337-788/BWellHealthSync-1.7.3-20261222.211337-788.xcframework.zip",
            checksum: "7ec08e5c5ae3a2ae63fea8c07aca0f64b4d9c4c152a386d8668fa548a582a138"
        )
    ]
)
