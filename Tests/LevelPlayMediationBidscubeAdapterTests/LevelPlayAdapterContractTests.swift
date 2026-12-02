import XCTest
@testable import LevelPlayMediationBidscubeAdapter

final class LevelPlayAdapterContractTests: XCTestCase {
    func testLevelPlayClassNamesMatchNSClassFromStringContract() {
        let names = [
            LevelPlayMediationBidscubeAdapterManifest.adapterClassName,
            LevelPlayMediationBidscubeAdapterManifest.bannerClassName,
            LevelPlayMediationBidscubeAdapterManifest.interstitialClassName,
            LevelPlayMediationBidscubeAdapterManifest.rewardedClassName
        ]
        XCTAssertEqual(names, [
            "ISBidscubeCustomAdapter",
            "ISBidscubeCustomBanner",
            "ISBidscubeCustomInterstitial",
            "ISBidscubeCustomRewardedVideo"
        ])
        #if canImport(IronSource)
        for name in names {
            XCTAssertNotNil(NSClassFromString(name), "LevelPlay cannot resolve \(name)")
        }
        #endif
    }

    func testPlacementIdAndUserIdParsing() {
        let configuration = ["placementId": "  place-1  ", "user_id": " user-9 "]
        XCTAssertEqual(
            BidscubeLevelPlayPlacementParsing.placementId(configuration: configuration, topLevel: [:]),
            "place-1"
        )
        XCTAssertEqual(
            BidscubeLevelPlayPlacementParsing.userId(configuration: configuration, topLevel: [:]),
            "user-9"
        )
        XCTAssertNil(BidscubeLevelPlayPlacementParsing.placementId(configuration: [:], topLevel: ["placementId": "   "]))
        XCTAssertTrue(BidscubeLevelPlayPlacementParsing.wantsImageInterstitial(
            configuration: ["interstitial_format": "image"],
            topLevel: [:]
        ))
        XCTAssertFalse(BidscubeLevelPlayPlacementParsing.wantsImageInterstitial(configuration: [:], topLevel: [:]))
    }

    func testNoFillAndInternalErrorMapping() {
        XCTAssertEqual(
            BidscubeLevelPlayFailureKind.fromSDK(errorCode: -9, errorMessage: "empty"),
            .noFill
        )
        XCTAssertEqual(
            BidscubeLevelPlayFailureKind.fromSDK(errorCode: -2, errorMessage: "HTTP 204"),
            .noFill
        )
        XCTAssertEqual(
            BidscubeLevelPlayFailureKind.fromSDK(errorCode: -2, errorMessage: "No ad fill"),
            .noFill
        )
        XCTAssertEqual(
            BidscubeLevelPlayFailureKind.fromSDK(errorCode: -1, errorMessage: "Failed to build request URL"),
            .internalError
        )
    }

    func testConsentAndMetadataWriteIABKeys() {
        let defaults = UserDefaults(suiteName: "LevelPlayAdapterContractTests")!
        defaults.removePersistentDomain(forName: "LevelPlayAdapterContractTests")

        BidscubeLevelPlayConsent.applyAdsConsent(true, defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidscubeLevelPlayConsent.purposeConsentsKey), "1")

        BidscubeLevelPlayConsent.applyAdsConsent(false, defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidscubeLevelPlayConsent.purposeConsentsKey), "0")

        BidscubeLevelPlayConsent.applyMetaData(key: "us_privacy", values: ["1YNN"], defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidscubeLevelPlayConsent.usPrivacyKey), "1YNN")

        BidscubeLevelPlayConsent.applyMetaData(key: "is_child_directed", values: ["true"], defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidscubeLevelPlayConsent.coppaStatusKey), "1")

        BidscubeLevelPlayConsent.applyMetaData(key: "coppa", values: ["0"], defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidscubeLevelPlayConsent.coppaStatusKey), "0")
    }

    func testDestroyAdDetachesBannerView() {
        let parent = UIView()
        let banner = UIView()
        parent.addSubview(banner)
        XCTAssertNotNil(banner.superview)
        BidscubeLevelPlayBannerLifetime.destroy(banner)
        XCTAssertNil(banner.superview)
    }

    func testVersionPins() {
        XCTAssertEqual(LevelPlayMediationBidscubeAdapterManifest.adapterVersion, "1.1.0")
        XCTAssertEqual(LevelPlayMediationBidscubeAdapterManifest.coreSDKVersion, "1.2.13")
        XCTAssertEqual(LevelPlayMediationBidscubeAdapterManifest.minimumIronSourceCocoaPodsVersion, "9.3.0.0")
        XCTAssertEqual(LevelPlayMediationBidscubeAdapterManifest.minimumIOSVersion, "14.0")
    }
}
