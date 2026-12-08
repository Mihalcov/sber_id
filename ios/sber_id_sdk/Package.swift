// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "sber_id_sdk",
    platforms: [
        .iOS("15.0"),
    ],
    products: [
        .library(name: "sber-id-sdk", targets: ["sber_id_sdk"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // Official iOS SIDSDK distribution moved to GitVerse. Products are
        // SIDSDKDynamic / SIDSDKStatic (xcframework module remains SIDSDK).
        .package(url: "https://gitverse.ru/sid_neon/SIDSDK.git", from: "4.1.1"),
    ],
    targets: [
        .target(
            name: "sber_id_sdk",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "SIDSDKDynamic", package: "SIDSDK"),
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy"),
            ]
        ),
    ]
)
