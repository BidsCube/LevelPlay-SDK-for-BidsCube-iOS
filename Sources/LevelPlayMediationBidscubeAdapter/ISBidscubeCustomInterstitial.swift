#if canImport(IronSource)
import Foundation
import UIKit
import IronSource
import bidscubeSdk

@objc(ISBidscubeCustomInterstitial)
public final class ISBidscubeCustomInterstitial: ISBaseInterstitial {
    private var showCallback: BidscubeInterstitialShowCallback?
    /// Ready state is per adapter instance. Load does not request a creative.
    private var readyPlacementId: String?

    public override func loadAd(with adData: ISAdData, delegate: ISInterstitialAdDelegate) {
        guard let placementId = bidscubePlacementId(from: adData) else {
            DispatchQueue.main.async {
                delegate.adDidFailToLoadWith(.internal, errorCode: ISAdapterErrorMissingParams, errorMessage: "Missing placementId")
            }
            return
        }
        guard BidscubeSDK.isInitialized() else {
            DispatchQueue.main.async {
                delegate.adDidFailToLoadWith(.internal, errorCode: ISAdapterErrorInternal, errorMessage: "BidscubeSDK is not initialized")
            }
            return
        }

        readyPlacementId = placementId
        DispatchQueue.main.async {
            delegate.adDidLoad()
        }
    }

    public override func isAdAvailable(with adData: ISAdData) -> Bool {
        guard let placementId = bidscubePlacementId(from: adData) else { return false }
        return placementId == readyPlacementId
    }

    public override func showAd(with viewController: UIViewController, adData: ISAdData, delegate: ISInterstitialAdDelegate) {
        let params = BidscubeLevelPlayServerParams.from(adData)
        guard let placementId = params.placementId else {
            DispatchQueue.main.async {
                delegate.adDidFailToShowWithErrorCode(ISAdapterErrorMissingParams, errorMessage: "Missing placementId")
            }
            return
        }

        guard placementId == readyPlacementId else {
            DispatchQueue.main.async {
                delegate.adDidFailToShowWithErrorCode(ISAdapterErrorAdExpired, errorMessage: "Interstitial ad is not ready")
            }
            return
        }

        readyPlacementId = nil
        let callback = BidscubeInterstitialShowCallback()
        callback.delegate = delegate
        showCallback = callback
        let present = {
            if params.imageInterstitial {
                BidscubeSDK.presentImageAd(placementId, from: viewController, callback: callback)
            } else {
                BidscubeSDK.showInterstitialVideoAd(placementId, from: viewController, callback: callback)
            }
        }
        if Thread.isMainThread {
            present()
        } else {
            DispatchQueue.main.async(execute: present)
        }
    }
}
#endif
