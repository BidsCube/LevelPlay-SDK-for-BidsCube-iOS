#if canImport(IronSource)
import Foundation
import UIKit
import IronSource
import bidscubeSdk

@objc(ISBidscubeCustomBanner)
public final class ISBidscubeCustomBanner: ISBaseBanner {
    private var bannerView: UIView?
    private var loadCallback: BidscubeBannerLoadCallback?

    public override func loadAd(with adData: ISAdData, viewController: UIViewController, size: ISBannerSize, delegate: ISBannerAdDelegate) {
        _ = viewController
        _ = size
        guard let placementId = bidscubePlacementId(from: adData) else {
            DispatchQueue.main.async {
                delegate.adDidFailToLoadWith(.internal, errorCode: ISAdapterErrorMissingParams, errorMessage: "Missing placementId")
            }
            return
        }

        destroyCurrentBanner()
        let callback = BidscubeBannerLoadCallback()
        callback.delegate = delegate
        loadCallback = callback
        let view = BidscubeSDK.getImageAdView(placementId, callback)
        bannerView = view
        callback.attach(view: view)
    }

    public override func destroyAd(with adData: ISAdData) {
        _ = adData
        destroyCurrentBanner()
    }

    private func destroyCurrentBanner() {
        if let banner = bannerView as? BannerAdView {
            banner.detachFromScreen()
        }
        BidscubeLevelPlayBannerLifetime.destroy(bannerView)
        loadCallback?.delegate = nil
        loadCallback = nil
        bannerView = nil
    }
}
#endif
