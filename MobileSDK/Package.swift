// swift-tools-version: 5.7.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MobileSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "MobileSDK",
            targets: ["MobileSDK"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/afterpay/sdk-ios", exact: "5.4.0"),
        .package(url: "https://github.com/PayDock/ios-core-networking", exact: "1.1.0")
    ],
    targets: [
        .target(
            name: "MobileSDK",
            dependencies: [
                .product(name: "Afterpay", package: "sdk-ios"),
                .product(name: "NetworkingLib", package: "ios-core-networking")
            ],
            path: "Sources"
            // Use access control properly in the source files to restrict the exposure of dependencies
        ),
        .testTarget(
            name: "MobileSDKTests",
            dependencies: ["MobileSDK"],
            path: "Tests",
            resources: [
                .copy("MobileSDKTests/Resources/JSON/card_tokenisation_error_response.json"),
                .copy("MobileSDKTests/Resources/JSON/card_tokenisation_success_response.json")
            ]
        ),
    ]
)
