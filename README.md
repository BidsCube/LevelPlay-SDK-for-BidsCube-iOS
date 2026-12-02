# LevelPlay adapter for Bidscube on iOS

Unity LevelPlay custom network adapter. This repository does not vendor the core SDK.

| Component | Version |
|-----------|---------|
| `LevelPlayMediationBidscubeAdapter` | 1.1.0 |
| `bidscube-sdk-ios` / CocoaPods `bidscubeSdk` | 1.2.13 |
| `IronSourceSDK` | 9.3.0.0 |
| iOS | 14.0+ |

Apple TV is not a LevelPlay target. `IronSourceSDK` publishes an iOS slice only.

## CocoaPods

```ruby
platform :ios, '14.0'
use_frameworks!

target 'YourApp' do
  pod 'IronSourceSDK', '9.3.0.0'
  pod 'LevelPlayMediationBidscubeAdapter', '1.1.0'
end
```

`bidscubeSdk` 1.2.13 is pulled in by the adapter pod.

## Swift Package Manager

```swift
.package(url: "https://github.com/BidsCube/LevelPlay-SDK-for-BidsCube-iOS.git", from: "1.1.0")
```

`ISBidscubeCustom*` types are compiled only when IronSource is linked (`canImport(IronSource)`). SwiftPM resolves `bidscubeSdk` but does not link IronSource, so production mediation still uses CocoaPods.

## Dashboard

- Base: `ISBidscubeCustomAdapter`
- Banner: `ISBidscubeCustomBanner`
- Interstitial: `ISBidscubeCustomInterstitial`
- Rewarded: `ISBidscubeCustomRewardedVideo`
- Instance parameter: `placementId`

Optional instance key `interstitial_format=image` uses `presentImageAd`. The default interstitial is `showInterstitialVideoAd` with the view controller LevelPlay passes in. Rewarded show is `showRewardedVideoAd`. `adDidReward` is sent only from `onUserRewarded`.

`ISBidscubeCustomAdapter.setConsent` and `setMetaDataWithKey` write the IAB UserDefaults keys the core SDK reads (`IABTCF_PurposeConsents`, `IABUSPrivacy_String`, `IABCOPPA_Status`) before init and load.

`ISBidscubeCustomAdapter.setUserId` is applied only when this adapter initializes the SDK (`SDKConfig.userId`). Instance keys `userId` / `user_id` override it.

See `CHANGELOG.md` and `docs/LEVELPLAY_MEDIATION.md`.

## Local checks

```bash
xcodebuild test -scheme LevelPlayMediationBidscubeAdapter -destination 'platform=iOS Simulator,name=iPhone 17' -skipPackagePluginValidation CODE_SIGNING_ALLOWED=NO
pod lib lint LevelPlayMediationBidscubeAdapter.podspec --allow-warnings
```

IronSource is not a SwiftPM dependency, so `ISBidscubeCustom*` compile only when `canImport(IronSource)` (CocoaPods). Unit tests cover placement parsing, no-fill mapping, consent keys, banner detach, and the `NSClassFromString` class names.

## License

MIT. See `LICENSE`.
