# LevelPlay mediation — iOS

Adapter 1.1.0. Core SDK is `bidscube-sdk-ios` 1.2.13 (`import bidscubeSdk`), not a copy in this repo. IronSourceSDK 9.3.0.0. iOS 14.0+.

```text
LevelPlay
    ↓
ISBidscubeCustom*  (CocoaPods, canImport(IronSource))
    ↓
bidscubeSdk 1.2.13
```

| Role | Class |
|------|-------|
| Base | `ISBidscubeCustomAdapter` |
| Banner | `ISBidscubeCustomBanner` |
| Interstitial | `ISBidscubeCustomInterstitial` |
| Rewarded | `ISBidscubeCustomRewardedVideo` |

Instance key: `placementId`. Optional `interstitial_format=image`.

`setConsent` / `setMetaDataWithKey` write `IABTCF_PurposeConsents`, `IABUSPrivacy_String`, and `IABCOPPA_Status` before init and load.

Banner: one `getImageAdView` on load, `destroyAd` removes the view. Fullscreen load does not request a creative. Show uses the LevelPlay view controller: `showInterstitialVideoAd` or `showRewardedVideoAd`. Reward only from `onUserRewarded`.

HTTP 204 / error code `-9` maps to `ISAdapterErrorType.noFill`. A show without a ready instance uses `ISAdapterErrorAdExpired`.
