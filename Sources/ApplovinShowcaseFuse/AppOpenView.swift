// Licensed under the GNU General Public License v3.0 or later
// SPDX-License-Identifier: GPL-3.0-or-later

import SwiftUI
import SkipAppLovin
#if canImport(AppLovinSDK)
import AppLovinSDK
#endif

struct AppOpenView: View {
    @State var viewModel = AppOpenViewModel()
    
    var body: some View {
        VStack {
            LogView(log: $viewModel.log)
            Button("Show") {
                viewModel.show()
            }
        }
    }
}

// SKIP @bridgeMembers
@Observable
class AppOpenViewModel: NSObject, MAAdDelegate, MAAdRevenueDelegate, MAAdRequestDelegate, MAAdReviewDelegate, MAAdExpirationDelegate {
    var log = DelegateLog()
    private let appOpenAd: MAAppOpenAd
    private var retryAttempt = 0.0
    
    override init() {
        appOpenAd = MAAppOpenAd(adUnitIdentifier: "YOUR_APP_OPEN_AD_UNIT_ID")
        super.init()
        appOpenAd.delegate = self
        appOpenAd.revenueDelegate = self
        appOpenAd.requestDelegate = self
        appOpenAd.adReviewDelegate = self
        appOpenAd.expirationDelegate = self
        appOpenAd.load()
    }
    
    func show() {
        appOpenAd.show()
    }
    
    // MARK: MAAdDelegate
    
    func didLoad(_ ad: MAAd) {
        log.didLoad(ad)
    }
    
    func didFailToLoadAd(forAdUnitIdentifier adUnitIdentifier: String, withError error: MAError) {
        print("didFailToLoadAd: \(adUnitIdentifier), \(error)")
        log.didFailToLoadAd(forAdUnitIdentifier: adUnitIdentifier, withError: error)
        retryAttempt += 1.0
        let delaySec = pow(2.0, min(6.0, retryAttempt))
        nonisolated(unsafe) let ad = appOpenAd
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(delaySec * 1_000_000_000))
            ad.load()
        }
    }
    
    func didDisplay(_ ad: MAAd) {
        log.didDisplay(ad)
    }
    
    func didHide(_ ad: MAAd) {
        log.didHide(ad)
        appOpenAd.load()
    }
    
    func didClick(_ ad: MAAd) {
        log.didClick(ad)
    }
    
    func didFail(toDisplay ad: MAAd, withError error: MAError) {
        log.didFail(toDisplay: ad, withError: error)
        appOpenAd.load()
    }
    
    // MARK: MAAdRevenueDelegate
    
    func didPayRevenue(for ad: MAAd) {
        log.didPayRevenue(for: ad)
    }
    
    // MARK: MAAdRequestDelegate
    
    func didStartAdRequest(forAdUnitIdentifier adUnitIdentifier: String) {
        log.didStartAdRequest(forAdUnitIdentifier: adUnitIdentifier)
    }
    
    // MARK: MAAdReviewDelegate
    
    func didGenerateCreativeIdentifier(_ creativeIdentifier: String, for ad: MAAd) {
        log.didGenerateCreativeIdentifier(creativeIdentifier, for: ad)
    }
    
    // MARK: MAAdExpirationDelegate
    
    func didReloadExpiredAd(_ expiredAd: MAAd, withNewAd newAd: MAAd) {
        log.didReloadExpiredAd(expiredAd, withNewAd: newAd)
    }
}
