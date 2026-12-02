#if canImport(IronSource)
import Foundation
import IronSource
import bidscubeSdk

@objc(ISBidscubeCustomAdapter)
public final class ISBidscubeCustomAdapter: ISBaseNetworkAdapter {
    /// Applied only when this adapter is the one that calls `BidscubeSDK.initialize`.
    private static var pendingUserId: String?

    /// Publisher user id sent as `user_id` when this adapter initializes the SDK.
    /// Ignored once `BidscubeSDK` is already initialized. bidscube-sdk-ios 1.2.13 bakes `userId` at init.
    @objc public static func setUserId(_ userId: String?) {
        if BidscubeSDK.isInitialized() {
            NSLog("BidscubeLevelPlay: setUserId ignored; BidscubeSDK is already initialized.")
            return
        }
        pendingUserId = BidscubeLevelPlayPlacementParsing.normalized(userId)
    }

    public override func setConsent(_ consent: Bool) {
        BidscubeLevelPlayConsent.applyAdsConsent(consent)
    }

    /// LevelPlay calls this selector when the adapter responds to it. `ISBaseNetworkAdapter` does not declare the metadata protocol, so this is not an `override`.
    @objc(setMetaDataWithKey:andValues:)
    public func setMetaDataWithKey(_ key: String, andValues values: NSMutableArray) {
        let strings = values.compactMap { $0 as? String }
        BidscubeLevelPlayConsent.applyMetaData(key: key, values: strings)
    }

    public override func `init`(_ adData: ISAdData, delegate: ISNetworkInitializationDelegate) {
        let params = BidscubeLevelPlayServerParams.from(adData)
        if !BidscubeSDK.isInitialized() {
            let userId = params.userId ?? ISBidscubeCustomAdapter.pendingUserId
            NSLog("BidscubeLevelPlay: initializing BidscubeSDK \(Constants.sdkVersion) from adapter config.")
            let config = SDKConfig.Builder()
                .enableLogging(false)
                .enableDebugMode(false)
                .defaultAdPosition(.fullScreen)
                .userId(userId)
                .build()
            BidscubeSDK.initialize(config: config)
        } else {
            NSLog("BidscubeLevelPlay: BidscubeSDK already initialized; LevelPlay will not override configuration.")
        }
        let succeed = BidscubeSDK.isInitialized()
        DispatchQueue.main.async {
            if succeed {
                delegate.onInitDidSucceed()
            } else {
                delegate.onInitDidFailWith(.internal, errorCode: ISAdapterErrorInternal, errorMessage: "BidscubeSDK initialization failed")
            }
        }
    }

    public override func networkSDKVersion() -> String {
        Constants.sdkVersion
    }

    public override func adapterVersion() -> String {
        LevelPlayMediationBidscubeAdapterManifest.adapterVersion
    }
}
#endif
