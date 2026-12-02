# Release status (LevelPlay — iOS)

**LevelPlay iOS:** adapter **1.1.0** for Banner, Interstitial, and Rewarded. Core SDK is CocoaPods `bidscubeSdk` **1.2.13** (not a copy in this repo). IronSourceSDK **9.3.0.0**. iOS **14.0+**.

**Integration:** CocoaPods. SwiftPM resolves `bidscubeSdk` but does not link IronSource, so `ISBidscubeCustom*` require `canImport(IronSource)`.

**OpenRTB 2.6:** not implemented. Endpoint override keys are ignored.

**Apple TV:** not a LevelPlay target. `IronSourceSDK` has no tvOS slice.

**Load/show:** banner loads once via `getImageAdView` and `destroyAd` detaches it. Interstitial and rewarded load only mark the instance ready. Show uses `showInterstitialVideoAd` / `showRewardedVideoAd` with LevelPlay's view controller. `interstitial_format=image` uses `presentImageAd`. Reward only from `onUserRewarded`.
