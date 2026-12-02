# Changelog

## 1.1.0

- Stop shipping a forked `Sources/BidscubeSDK` 1.0.2. The adapter depends on `bidscube-sdk-ios` / CocoaPods `bidscubeSdk` 1.2.13.
- Compatibility: adapter 1.1.0, core SDK 1.2.13, IronSourceSDK 9.3.0.0, iOS 14.0+. The core podspec still says iOS 13, but its `SKAdNetworkManager` is iOS 14-only, so this adapter requires 14.
- Forward LevelPlay `setConsent` and `setMetaData` into the IAB `UserDefaults` keys the core SDK reads before init and load.
- Map HTTP 204 / `ErrorCodes.noFill` (-9) to `ISAdapterErrorType.noFill`. Missing `placementId` stays internal. A show without a ready instance is `ISAdapterErrorAdExpired`.
- Rewarded `adDidReward` is fired only from `onUserRewarded`. Interstitial show uses `showInterstitialVideoAd` with LevelPlay's view controller (`interstitial_format=image` still uses `presentImageAd`).
- `destroyAd` detaches the banner view between waterfall requests.
- Add `PrivacyInfo.xcprivacy` to the SPM target and the podspec resource bundle.

## 1.0.2

- Embedded SDK fork: `user_id` on ad requests, one fullscreen show, and a tvOS rendering path. That fork is removed in 1.1.0.
