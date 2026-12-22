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
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261222.180319-784/BWellSDK-1.7.3-20261222.180319-784.xcframework.zip",
            checksum: "e718607ae8a58bdeb0139d628d5899f62a8d0866a92eeb1f5d1ba811d8968a4a"
        ),
        .binaryTarget(
            name: "BWellHealthSync",
            url: "https://artifacts.bwell.com/artifactory/bwell-sdk-swift-snapshot/com/bwell/bwell-sdk-swift/1.7.3-20261222.180319-784/BWellHealthSync-1.7.3-20261222.180319-784.xcframework.zip",
            checksum: "ae2601abce24080c0bc6e8aeee57deac755be3207279b86d268a086a27ae0e65"
        )
    ]
)
