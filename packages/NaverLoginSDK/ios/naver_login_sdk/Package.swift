// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "naver_login_sdk",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "naver-login-sdk", targets: ["naver_login_sdk"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/naver/naveridlogin-sdk-ios-swift.git", from: "5.2.1")
    ],
    targets: [
        .target(
            name: "naver_login_sdk",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "NidThirdPartyLogin", package: "naveridlogin-sdk-ios-swift")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
