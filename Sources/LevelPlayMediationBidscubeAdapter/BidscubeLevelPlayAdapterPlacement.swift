#if canImport(IronSource)
import Foundation
import IronSource

struct BidscubeLevelPlayServerParams {
    let placementId: String?
    let userId: String?
    let imageInterstitial: Bool

    static func from(_ adData: ISAdData) -> BidscubeLevelPlayServerParams {
        let fields = stringFields(from: adData)
        if fields.configuration["request_authority"] != nil
            || fields.configuration["ssp_host"] != nil
            || fields.configuration["stats_authority"] != nil
            || fields.topLevel["request_authority"] != nil
            || fields.topLevel["ssp_host"] != nil
            || fields.topLevel["stats_authority"] != nil {
            NSLog("BidscubeLevelPlay: request_authority / ssp_host / stats_authority are ignored; bidscube-sdk-ios keeps its built-in SSP endpoint.")
        }
        return BidscubeLevelPlayServerParams(
            placementId: BidscubeLevelPlayPlacementParsing.placementId(
                configuration: fields.configuration,
                topLevel: fields.topLevel
            ),
            userId: BidscubeLevelPlayPlacementParsing.userId(
                configuration: fields.configuration,
                topLevel: fields.topLevel
            ),
            imageInterstitial: BidscubeLevelPlayPlacementParsing.wantsImageInterstitial(
                configuration: fields.configuration,
                topLevel: fields.topLevel
            )
        )
    }

    private static func stringFields(from adData: ISAdData) -> (configuration: [String: String], topLevel: [String: String]) {
        let configuration = adData.value(forKey: "configuration") as? [String: Any] ?? [:]
        var configStrings: [String: String] = [:]
        for (key, value) in configuration {
            if let string = value as? String {
                configStrings[key] = string
            }
        }
        var topLevel: [String: String] = [:]
        for key in [
            LevelPlayMediationBidscubeAdapterManifest.placementInstanceKey,
            "userId", "user_id", "interstitial_format",
            "request_authority", "ssp_host", "stats_authority"
        ] {
            if let string = adData.value(forKey: key) as? String {
                topLevel[key] = string
            }
        }
        return (configStrings, topLevel)
    }
}

func bidscubePlacementId(from adData: ISAdData) -> String? {
    BidscubeLevelPlayServerParams.from(adData).placementId
}
#endif
