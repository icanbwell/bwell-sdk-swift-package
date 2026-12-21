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
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261221.220407-778/BWellSDK-1.7.3-20261221.220407-778.xcframework.zip",
            checksum: "111d418c72f395da2d3cb806e81ac63ad7732bcb812524b86252558f0b80a48a"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261221.220407-778/BWellHealthSync-1.7.3-20261221.220407-778.xcframework.zip",
            checksum: "544b0f7a75ca1d505682c8bb52958bab504a7ea842020e22727c96fd5776d941"
        )
    ]
)
