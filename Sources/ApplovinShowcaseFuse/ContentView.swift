// Licensed under the GNU General Public License v3.0 or later
// SPDX-License-Identifier: GPL-3.0-or-later

import SwiftUI
import SkipAppLovin
#if canImport(AppLovinSDK)
import AppLovinSDK
#endif

struct ContentView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @State var appLovinInitialized = false
    var body: some View {
        if !appLovinInitialized {
           ProgressView()
                .task {
                    // If you want to test your own AppLovin SDK key, change the value here and update the bundle identifier in Skip.env.
                    let YOUR_SDK_KEY = "05TMDQ5tZabpXQ45_UTbmEGNUtVAzSTzT6KmWQc5_CuWdzccS4DCITZoL3yIWUG3bbq60QC_d4WF28tUC4gVTF"
                    ALPrivacySettings.setDoNotSell(true)
                    ALPrivacySettings.setHasUserConsent(false)
                    
                    //SkipAppLovin.current.settings.isVerboseLoggingEnabled = true
                    let result = await SkipAppLovin.current.initialize(sdkKey: YOUR_SDK_KEY)
                    #if !SKIP_BRIDGE
                    logger.info("initialized: \(result)")
                    #else
                    print("initialized: \(result)")
                    #endif
                    appLovinInitialized = true
                }
        } else {
            NavigationStack {
                List {
                    Section("Interstitials") {
                        NavigationLink("Interstitial") {
                            InterstitialView()
                        }
                        NavigationLink("App Open Ad") {
                            AppOpenView()
                        }
                        NavigationLink("Rewarded Ad") {
                            RewardedView()
                        }
                    }
                    Section("Banners") {
                        NavigationLink("Banner") {
                            BannerView()
                        }
                        if horizontalSizeClass != .compact {
                            NavigationLink("Leader") {
                                LeaderView()
                            }
                        }
                        NavigationLink("Flexible Banner (resizes with width)") {
                            FlexibleBannerView()
                        }
                        NavigationLink("Flexible Banner in adaptive mode") {
                            AdaptiveBannerView()
                        }
                        NavigationLink("MREC") {
                            MrecView()
                        }
                    }
                    Section("Debuggers") {
                        Button("Mediation Debugger") {
                            SkipAppLovin.current.showMediationDebugger()
                        }
                        Button("Creative Debugger") {
                            SkipAppLovin.current.showCreativeDebugger()
                        }
                    }
                }
            }
        }
    }
}
