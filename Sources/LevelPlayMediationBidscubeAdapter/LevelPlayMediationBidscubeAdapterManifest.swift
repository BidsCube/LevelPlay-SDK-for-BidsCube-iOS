import Foundation

/// Adapter identity LevelPlay resolves with `NSClassFromString`, plus the pinned core / IronSource versions.
public enum LevelPlayMediationBidscubeAdapterManifest {
    public static let adapterVersion = "1.1.0"
    /// Pinned `bidscube-sdk-ios` / CocoaPods `bidscubeSdk` release. Runtime `networkSDKVersion()` reads `Constants.sdkVersion`.
    public static let coreSDKVersion = "1.2.13"
    public static let minimumIronSourceCocoaPodsVersion = "9.3.0.0"
    public static let minimumIOSVersion = "14.0"
    public static let placementInstanceKey = "placementId"

    public static let adapterClassName = "ISBidscubeCustomAdapter"
    public static let bannerClassName = "ISBidscubeCustomBanner"
    public static let interstitialClassName = "ISBidscubeCustomInterstitial"
    public static let rewardedClassName = "ISBidscubeCustomRewardedVideo"

    public static let integrationNote =
        "ISBidscubeCustomAdapter, Banner, Interstitial, and Rewarded require CocoaPods: bidscubeSdk + IronSourceSDK + LevelPlayMediationBidscubeAdapter."
}
