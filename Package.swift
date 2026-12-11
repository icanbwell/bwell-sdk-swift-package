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
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261211.182321-774/BWellSDK-1.7.3-20261211.182321-774.xcframework.zip",
            checksum: "f0b4670a618902fc6da4cc619f2cd462de1f35a97839e6536109ab53402cf973"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261211.182321-774/BWellHealthSync-1.7.3-20261211.182321-774.xcframework.zip",
            checksum: "51425643141203c78a9cbf71d9e064ff894dd0dca215e93696f5b91beaf70245"
        )
    ]
)
