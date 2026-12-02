import Foundation

/// LevelPlay load/show failure class, independent of the IronSource module so tests can run under SwiftPM.
public enum BidscubeLevelPlayFailureKind: Equatable {
    case noFill
    case missingParams
    case adExpired
    case internalError

    /// `Constants.ErrorCodes.noFill` in bidscube-sdk-ios 1.2.13.
    public static let sdkNoFillErrorCode = -9

    public static func fromSDK(errorCode: Int, errorMessage: String) -> BidscubeLevelPlayFailureKind {
        let message = errorMessage.lowercased()
        if errorCode == sdkNoFillErrorCode
            || message.contains("204")
            || message.contains("no fill")
            || message.contains("no ad fill") {
            return .noFill
        }
        return .internalError
    }
}
