import Foundation

/// Writes the IAB keys `bidscube-sdk-ios` reads on each ad request (`DeviceInfo`).
/// LevelPlay calls `setConsent` / `setMetaData` before init and load.
public enum BidscubeLevelPlayConsent {
    public static let purposeConsentsKey = "IABTCF_PurposeConsents"
    public static let usPrivacyKey = "IABUSPrivacy_String"
    public static let coppaStatusKey = "IABCOPPA_Status"

    public static func applyAdsConsent(_ granted: Bool, defaults: UserDefaults = .standard) {
        defaults.set(granted ? "1" : "0", forKey: purposeConsentsKey)
    }

    public static func applyMetaData(key: String, values: [String], defaults: UserDefaults = .standard) {
        let value = values
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .first { !$0.isEmpty }
        switch key.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() {
        case "us_privacy", "usprivacy", "do_not_sell":
            if let value {
                defaults.set(value, forKey: usPrivacyKey)
            }
        case "coppa", "is_child_directed":
            defaults.set(isAffirmative(value) ? "1" : "0", forKey: coppaStatusKey)
        case "gdpr", "gdpr_consent":
            if let value {
                defaults.set(value, forKey: purposeConsentsKey)
            } else {
                defaults.set(isAffirmative(value) ? "1" : "0", forKey: purposeConsentsKey)
            }
        default:
            break
        }
    }

    private static func isAffirmative(_ value: String?) -> Bool {
        guard let value else { return false }
        switch value.lowercased() {
        case "1", "true", "yes", "y":
            return true
        default:
            return false
        }
    }
}
