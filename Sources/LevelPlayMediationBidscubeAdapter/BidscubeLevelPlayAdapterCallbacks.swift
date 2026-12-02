#if canImport(IronSource)
import Foundation
import UIKit
import IronSource
import bidscubeSdk

// MARK: - Banner

final class BidscubeBannerLoadCallback: NSObject, AdCallback {
    weak var delegate: ISBannerAdDelegate?
    var adView: UIView?
    var finished = false
    var didLoad = false

    func attach(view: UIView) {
        adView = view
        maybeDispatchLoaded()
    }

    private func maybeDispatchLoaded() {
        guard !finished, didLoad, let adView else { return }
        finished = true
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidLoad(adView)
            self?.delegate?.adDidOpen()
        }
    }

    func onAdLoading(_ placementId: String) {}
    func onAdLoaded(_ placementId: String) {
        didLoad = true
        maybeDispatchLoaded()
    }
    func onAdDisplayed(_ placementId: String) {}
    func onAdClicked(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidClick()
        }
    }
    func onAdClosed(_ placementId: String) {}
    func onAdFailed(_ placementId: String, errorCode: Int, errorMessage: String) {
        guard !finished else { return }
        finished = true
        let mapped = BidscubeLevelPlayFailureKind.fromSDK(errorCode: errorCode, errorMessage: errorMessage)
        let type: ISAdapterErrorType = mapped == .noFill ? .noFill : .internal
        let code = errorCode != 0 ? errorCode : ISAdapterErrorInternal
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidFailToLoadWith(type, errorCode: code, errorMessage: errorMessage)
        }
    }
}

// MARK: - Interstitial

final class BidscubeInterstitialShowCallback: NSObject, AdCallback {
    weak var delegate: ISInterstitialAdDelegate?

    func onAdLoading(_ placementId: String) {}
    func onAdLoaded(_ placementId: String) {}
    func onAdDisplayed(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidOpen()
        }
    }
    func onAdClicked(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidClick()
        }
    }
    func onAdClosed(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidClose()
        }
    }
    func onAdFailed(_ placementId: String, errorCode: Int, errorMessage: String) {
        let code = errorCode != 0 ? errorCode : ISAdapterErrorInternal
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidFailToShowWithErrorCode(code, errorMessage: errorMessage)
        }
    }
}

// MARK: - Rewarded

final class BidscubeRewardedShowCallback: NSObject, AdCallback {
    weak var delegate: ISRewardedVideoAdDelegate?
    private let rewardGuard = BidscubeRewardedRewardGuard()

    func onAdLoading(_ placementId: String) {}
    func onAdLoaded(_ placementId: String) {}
    func onAdDisplayed(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            guard let delegate = self?.delegate else { return }
            delegate.adDidOpen()
            bidscubeInvokeOptional(delegate, selector: "adDidBecomeVisible")
        }
    }
    func onAdClicked(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidClick()
        }
    }
    func onAdClosed(_ placementId: String) {
        rewardGuard.onClosedBeforeCompletion()
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidClose()
        }
    }
    func onAdFailed(_ placementId: String, errorCode: Int, errorMessage: String) {
        rewardGuard.onShowFailed()
        let code = errorCode != 0 ? errorCode : ISAdapterErrorInternal
        DispatchQueue.main.async { [weak self] in
            self?.delegate?.adDidFailToShowWithErrorCode(code, errorMessage: errorMessage)
        }
    }
    func onVideoAdStarted(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            guard let delegate = self?.delegate else { return }
            bidscubeInvokeOptional(delegate, selector: "adDidStart")
        }
    }
    func onVideoAdCompleted(_ placementId: String) {
        DispatchQueue.main.async { [weak self] in
            guard let delegate = self?.delegate else { return }
            bidscubeInvokeOptional(delegate, selector: "adDidEnd")
        }
    }
    func onVideoAdSkipped(_ placementId: String) {
        rewardGuard.onVideoSkipped()
    }
    func onUserRewarded(_ placementId: String) {
        rewardGuard.onVideoCompleted()
        rewardGuard.maybeReward(delegate)
    }
}
#endif
