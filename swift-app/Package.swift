// swift-tools-version:5.5
// Damn Vulnerable SCA - Swift Package Manager
// DO NOT USE IN PRODUCTION - Contains deliberately vulnerable dependencies

import PackageDescription

let package = Package(
    name: "DamnVulnerableSCA",
    platforms: [
        .macOS(.v12),
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "DamnVulnerableSCA",
            targets: ["DamnVulnerableSCA"])
    ],
    dependencies: [
        // Vapor web framework
        .package(url: "https://github.com/vapor/vapor.git", from: "4.40.0"),

        // Alamofire - HTTP networking
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.4.0"),

        // CryptoSwift - check for vulnerabilities
        .package(url: "https://github.com/krzyzanowskim/CryptoSwift.git", from: "1.3.0"),

        // SwiftyJSON - older versions
        .package(url: "https://github.com/SwiftyJSON/SwiftyJSON.git", from: "5.0.0"),

        // YAML
        .package(url: "https://github.com/jpsim/Yams.git", from: "4.0.0"),

        // SwiftLog
        .package(url: "https://github.com/apple/swift-log.git", from: "1.4.0"),
    ],
    targets: [
        .target(
            name: "DamnVulnerableSCA",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "CryptoSwift", package: "CryptoSwift"),
                .product(name: "SwiftyJSON", package: "SwiftyJSON"),
                .product(name: "Yams", package: "Yams"),
                .product(name: "Logging", package: "swift-log"),
            ]),
        .testTarget(
            name: "DamnVulnerableSCATests",
            dependencies: ["DamnVulnerableSCA"]),
    ]
)
