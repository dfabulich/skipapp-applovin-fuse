// Licensed under the GNU General Public License v3.0 or later
// SPDX-License-Identifier: GPL-3.0-or-later

import SwiftUI
import SkipAppLovin
#if canImport(AppLovinSDK)
import AppLovinSDK
#endif

struct BannerView: View {
    @State var log = DelegateLog()
    
    var body: some View {
        VStack {
            SkipAppLovinAdView(
                bannerAdUnitIdentifier: "YOUR_AD_UNIT_ID",
                adFormat: .banner,
                delegate: log,
                revenueDelegate: log,
                requestDelegate: log,
                adReviewDelegate: log
            )
            LogView(log: $log)
        }
    }
}

struct LeaderView: View {
    @State var log = DelegateLog()
    
    var body: some View {
        VStack {
            SkipAppLovinAdView(
                bannerAdUnitIdentifier: "YOUR_AD_UNIT_ID",
                adFormat: .leader,
                delegate: log,
                revenueDelegate: log,
                requestDelegate: log,
                adReviewDelegate: log
            )
            LogView(log: $log)
        }
    }
}

struct MrecView: View {
    @State var log = DelegateLog()
    
    var body: some View {
        VStack {
            SkipAppLovinAdView(
                bannerAdUnitIdentifier: "YOUR_AD_UNIT_ID",
                adFormat: .mrec,
                delegate: log,
                revenueDelegate: log,
                requestDelegate: log,
                adReviewDelegate: log
            )
            LogView(log: $log)
        }
    }
}

struct FlexibleBannerView: View {
    @State var log = DelegateLog()
    
    var body: some View {
        VStack {
            SkipAppLovinFlexibleBannerAdView(
                bannerAdUnitIdentifier: "YOUR_AD_UNIT_ID",
                delegate: log,
                revenueDelegate: log,
                requestDelegate: log,
                adReviewDelegate: log
            )
            LogView(log: $log)
        }
    }
}

struct AdaptiveBannerView: View {
    @State var log = DelegateLog()
    
    var body: some View {
        VStack {
            let config = MAAdViewConfiguration { builder in
                builder.adaptiveType = MAAdViewAdaptiveType.anchored
            }
            SkipAppLovinFlexibleBannerAdView(
                bannerAdUnitIdentifier: "YOUR_AD_UNIT_ID",
                configuration: config,
                delegate: log,
                revenueDelegate: log,
                requestDelegate: log,
                adReviewDelegate: log
            )
            LogView(log: $log)
        }
    }
}
