// swift-tools-version:6.0
// LevelPlay custom adapter. The core SDK is bidscube-sdk-ios, not a copy in this repo.
import PackageDescription

let package = Package(
    name: "LevelPlayMediationBidscubeAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "LevelPlayMediationBidscubeAdapter",
            targets: ["LevelPlayMediationBidscubeAdapter"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/BidsCube/bidscube-sdk-ios.git", from: "1.2.13")
    ],
    targets: [
        // `bidscubeSdk` is the CocoaPods module (`import bidscubeSdk` inside `#if canImport(IronSource)`).
        // Linking the SPM product here does not compile: bidscube-sdk-ios 1.2.13 sets Swift 6 and iOS 13,
        // and current Xcode then fails on `NetworkManager.shared` or on `SKAdNetworkManager` (iOS 14+).
        .target(
            name: "LevelPlayMediationBidscubeAdapter",
            dependencies: [],
            path: "Sources/LevelPlayMediationBidscubeAdapter",
            resources: [
                .copy("PrivacyInfo.xcprivacy")
            ]
        ),
        .testTarget(
            name: "LevelPlayMediationBidscubeAdapterTests",
            dependencies: ["LevelPlayMediationBidscubeAdapter"],
            path: "Tests/LevelPlayMediationBidscubeAdapterTests"
        )
    ],
    swiftLanguageModes: [.v5]
)
