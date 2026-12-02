import UIKit

enum BidscubeLevelPlayBannerLifetime {
    /// Detaches the banner LevelPlay is done with so the next waterfall request does not keep the old view.
    static func destroy(_ view: UIView?) {
        view?.removeFromSuperview()
    }
}
