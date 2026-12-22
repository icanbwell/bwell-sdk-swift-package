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
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261222.184349-785/BWellSDK-1.7.3-20261222.184349-785.xcframework.zip",
            checksum: "4cd96c0ba2d106a8feb863d09ac1d22008b52f067af5adeeb59e603a73de54d8"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261222.184349-785/BWellHealthSync-1.7.3-20261222.184349-785.xcframework.zip",
            checksum: "741029d34b34324768387d2528b3e77e7dabaef1e36b4582f944c136c303605d"
        )
    ]
)
