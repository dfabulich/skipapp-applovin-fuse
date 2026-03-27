// Licensed under the GNU General Public License v3.0 or later
// SPDX-License-Identifier: GPL-3.0-or-later

import SwiftUI
import SkipAppLovin
#if canImport(AppLovinSDK)
import AppLovinSDK
#endif

struct LogView: View {
    @Binding var log: DelegateLog
    var body: some View {
        List {
            ForEach(Array(log.messages.enumerated()), id: \.offset) { (_, message) in
                Text(message)
            }
        }
        .frame(maxHeight: .infinity)
    }
}

// SKIP @bridgeMembers
@Observable class DelegateLog: NSObject, MAAdViewAdDelegate, MAAdRevenueDelegate, MAAdRequestDelegate, MAAdReviewDelegate, MAAdExpirationDelegate {
    var messages: [String] = []
    
    func didExpand(_ ad: MAAd) {
        messages.append("didExpand: \(ad)")
    }
    
    func didCollapse(_ ad: MAAd) {
        messages.append("didCollapse: \(ad)")
    }
    
    func didLoad(_ ad: MAAd) {
        messages.append("didLoad: \(ad)")
    }
    
    func didFailToLoadAd(forAdUnitIdentifier adUnitIdentifier: String, withError error: MAError) {
        messages.append("didFailToLoadAd: \(adUnitIdentifier), \(error)")
    }
    
    func didDisplay(_ ad: MAAd) {
        messages.append("didDisplay: \(ad)")
    }
    
    func didHide(_ ad: MAAd) {
        messages.append("didHide: \(ad)")
    }
    
    func didClick(_ ad: MAAd) {
        messages.append("didClick: \(ad)")
    }
    
    func didFail(toDisplay ad: MAAd, withError error: MAError) {
        messages.append("didFail(toDisplay: \(ad), withError: \(error)")
    }
    
    func didPayRevenue(for ad: MAAd) {
        messages.append("didPayRevenue: \(ad)")
    }
    
    // MARK: MAAdRequestDelegate
    
    func didStartAdRequest(forAdUnitIdentifier adUnitIdentifier: String) {
        messages.append("didStartAdRequest: \(adUnitIdentifier)")
    }
    
    // MARK: MAAdReviewDelegate
    
    func didGenerateCreativeIdentifier(_ creativeIdentifier: String, for ad: MAAd) {
        messages.append("didGenerateCreativeIdentifier: \(creativeIdentifier), for: \(ad)")
    }
    
    // MARK: MAAdExpirationDelegate
    
    func didReloadExpiredAd(_ expiredAd: MAAd, withNewAd newAd: MAAd) {
        messages.append("didReloadExpiredAd: \(expiredAd), withNewAd: \(newAd)")
    }
}
