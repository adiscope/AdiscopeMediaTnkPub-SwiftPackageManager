// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdiscopeMediaTnkPub",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AdiscopeMediaTnkPub",
            targets: ["AdiscopeMediaTnkPubTarget"]
        ),
    ],
    targets: [
        .target(
            name: "AdiscopeMediaTnkPubTarget",
            dependencies: [
                .target(name: "AdiscopeMediaTnkPub"),
                .target(name: "TnkPubSdk"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AdiscopeMediaTnkPub",
            url: "https://github.com/adiscope/AdiscopeMediaTnkPub-SwiftPackageManager/releases/download/5.7.0-rc.1/AdiscopeMediaTnkPub.xcframework.zip",
            checksum: "1fa5cf68b0425fa4e59f0ef9b75c62480e8a8521a5e8b704e23cff2af470f7b8"
        ),
        .binaryTarget(
            name: "TnkPubSdk",
            url: "https://github.com/adiscope/AdiscopeMediaTnkPub-SwiftPackageManager/releases/download/5.7.0-rc.1/TnkPubSdk.xcframework.zip",
            checksum: "202f95101e7f4153f6922825464c7292719cc01a754a06dfb79529ba974163e2"
        ),
    ]
)
