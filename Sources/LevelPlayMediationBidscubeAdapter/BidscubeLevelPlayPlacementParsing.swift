import Foundation

enum BidscubeLevelPlayPlacementParsing {
    static func normalized(_ raw: String?) -> String? {
        guard let raw else { return nil }
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    static func placementId(configuration: [String: String], topLevel: [String: String]) -> String? {
        let key = LevelPlayMediationBidscubeAdapterManifest.placementInstanceKey
        return normalized(configuration[key]) ?? normalized(topLevel[key])
    }

    static func userId(configuration: [String: String], topLevel: [String: String]) -> String? {
        normalized(configuration["userId"])
            ?? normalized(configuration["user_id"])
            ?? normalized(topLevel["userId"])
            ?? normalized(topLevel["user_id"])
    }

    static func wantsImageInterstitial(configuration: [String: String], topLevel: [String: String]) -> Bool {
        let raw = normalized(configuration["interstitial_format"]) ?? normalized(topLevel["interstitial_format"])
        return raw?.caseInsensitiveCompare("image") == .orderedSame
    }
}
