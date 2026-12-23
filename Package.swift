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
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261223.162412-789/BWellSDK-1.7.3-20261223.162412-789.xcframework.zip",
            checksum: "d81e152c674e650e903acbabafcd75296e9e18d6dbed51b82c1ba26714e6dc4d"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261223.162412-789/BWellHealthSync-1.7.3-20261223.162412-789.xcframework.zip",
            checksum: "27506724a51dfa280f55615d5e48caf2d23448dd550f18f5722dfb491812d007"
        )
    ]
)
