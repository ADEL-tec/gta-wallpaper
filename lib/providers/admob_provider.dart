import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../data/constant.dart';

class AdmobProvider with ChangeNotifier {
  InterstitialAd? _imageInterstitial;
  InterstitialAd? _buttonInterstitial;
  // RewardedAd? _rewardedAd;
  AppOpenAd? _appOpenAd;
  RewardedInterstitialAd? _rewardedInterstitialAd;

  Future<void> loadAds() async {
    await loadAppOpenAd();
    await createInterstitialAd();
    await createInterstitialAd(index: 1);
    await createRewardedInterstitialAd();
    // await createRewardedAd();
  }

  /* APP OPEN  */

  Future<void> loadAppOpenAd() async {
    //log('start loading app Open ad');
    await AppOpenAd.load(
      adUnitId: appOpenId,

      //orientation: AppOpenAd.orientationPortrait,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          //log('App Open Ad loaded');
          _appOpenAd = ad;
        },
        onAdFailedToLoad: (error) {
          // Handle the error.
          //log('App Open Ad failed to load');
          loadAppOpenAd();
        },
      ),
    );
  }

  Future<void> showAppOpenAd([Function()? action]) async {
    if (_appOpenAd == null) {
      //log('Tried to show appOpen ad before available.');
      if (action != null) action();
      loadAppOpenAd();
      return;
    }
    // Set the fullScreenContentCallback and show the ad.
    _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        //log('AppOpenAdd: $ad onAdShowedFullScreenContent');
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        //log('AppOpenAdd: $ad onAdFailedToShowFullScreenContent: $error');
        ad.dispose();
        _appOpenAd = null;
        if (action != null) action();

        loadAppOpenAd();
      },
      onAdDismissedFullScreenContent: (ad) {
        //log('AppOpenAdd: $ad onAdDismissedFullScreenContent');
        ad.dispose();
        _appOpenAd = null;
        if (action != null) action();

        loadAppOpenAd();
      },
    );
    await _appOpenAd!.show();
  }

  /* INTERSTITIAL */
  Future<void> createInterstitialAd({index = 0}) async {
    await InterstitialAd.load(
      adUnitId: index == 0 ? buttonInterstitialId : imageInterstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          // Keep a reference to the ad so you can show it later.
          //log('Interstitial Ad loaded');
          if (index == 0) {
            _buttonInterstitial = ad;
          } else {
            _imageInterstitial = ad;
          }
        },
        onAdFailedToLoad: (LoadAdError error) {
          //log('InterstitialAd failed to load: $error');
        },
      ),
    );
  }

  Future<void> showButtonInterstitialAd() async {
    if (_buttonInterstitial == null) {
      //log('InterstitialAd Warning: attempt to show interstitial before loaded.');
      return;
    }
    _buttonInterstitial!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) {
        //log('InterstitialAd: $ad onAdShowedFullScreenContent.'),
      },
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        //log('InterstitialAd: $ad onAdDismissedFullScreenContent.');
        ad.dispose();
        createInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        //log('InterstitialAd $ad onAdFailedToShowFullScreenContent: $error');
        ad.dispose();
        createInterstitialAd();
      },
    );
    await _buttonInterstitial!.show();
    _buttonInterstitial = null;
  }

  Future<void> showImageInterstitialAd() async {
    if (_imageInterstitial == null) {
      //log('InterstitialAd Warning: attempt to show interstitial before loaded.');
      return;
    }
    _imageInterstitial!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) {
        //log('InterstitialAd: $ad onAdShowedFullScreenContent.'),
      },
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        //log('InterstitialAd: $ad onAdDismissedFullScreenContent.');
        ad.dispose();
        createInterstitialAd(index: 1);
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        //log('InterstitialAd $ad onAdFailedToShowFullScreenContent: $error');
        ad.dispose();
        createInterstitialAd(index: 1);
      },
    );
    await _imageInterstitial!.show();
    _imageInterstitial = null;
  }

  /* Reward */
  // Future<void> createRewardedAd() async {
  //   await RewardedAd.load(
  //     adUnitId: rewardedId,
  //     request: const AdRequest(),
  //     rewardedAdLoadCallback: RewardedAdLoadCallback(
  //       onAdLoaded: (RewardedAd ad) {
  //         log('RewardedAd: $ad loaded.');
  //         // Keep a reference to the ad so you can show it later.
  //         _rewardedAd = ad;
  //       },
  //       onAdFailedToLoad: (LoadAdError error) {
  //         log('RewardedAd failed to load: $error');
  //       },
  //     ),
  //   );
  // }

  // Future<void> showRewardedAd(BuildContext context,
  //     Function(AdWithoutView, RewardItem) onUserEarnedReward) async {
  //   if (_rewardedAd == null) {
  //     showSnackBar(context,
  //         'There is an error connection, wait for load new Reward Ad.');
  //     log('RewardedAd Warning: attempt to show video before loaded.');
  //     return;
  //   }
  //   _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
  //     onAdShowedFullScreenContent: (RewardedAd ad) =>
  //         log('RewardedAd: $ad onAdShowedFullScreenContent.'),
  //     onAdDismissedFullScreenContent: (RewardedAd ad) {
  //       log('RewardedAd: $ad onAdDismissedFullScreenContent.');

  //       ad.dispose();
  //       createRewardedAd();
  //     },
  //     onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
  //       log('RewardedAd: $ad onAdFailedToShowFullScreenContent: $error');
  //       showSnackBar(context,
  //           'There is an error connection, wait for load new Reward Ad.');
  //       ad.dispose();
  //       createRewardedAd();
  //     },
  //     onAdImpression: (RewardedAd ad) =>
  //         log('RewardedAd: $ad impression occurred.'),
  //   );
  //   await _rewardedAd!
  //       .show(onUserEarnedReward: onUserEarnedReward)
  //       .then((value) {
  //     createRewardedAd();
  //   });
  //   _rewardedAd = null;
  // }

  /* Reward Interstitial */
  Future<void> createRewardedInterstitialAd() async {
    RewardedInterstitialAd.load(
      adUnitId: rewardInterstitialId,
      request: const AdRequest(),
      rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
        onAdLoaded: (RewardedInterstitialAd ad) {
          //log('RewardedInterstitialAd: $ad loaded.');
          // Keep a reference to the ad so you can show it later.
          _rewardedInterstitialAd = ad;
        },
        onAdFailedToLoad: (LoadAdError error) {
          //log('RewardedInterstitialAd failed to load: $error');
        },
      ),
    );
  }

  Future<void> showRewardInterstitial(
    BuildContext context,
    Function(AdWithoutView, RewardItem) onUserEarnedReward,
  ) async {
    if (_rewardedInterstitialAd == null) {
      //log('RewardedInterstitialAd Warning: attempt to show interstitial before loaded.');
      return;
    }
    _rewardedInterstitialAd!
        .fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (RewardedInterstitialAd ad) {
        //log('RewardedInterstitialAd: $ad onAdShowedFullScreenContent.'),
      },
      onAdDismissedFullScreenContent: (RewardedInterstitialAd ad) {
        //log('RewardedInterstitialAd: $ad onAdDismissedFullScreenContent.');
        ad.dispose();
        createRewardedInterstitialAd();
      },
      onAdFailedToShowFullScreenContent:
          (RewardedInterstitialAd ad, AdError error) {
            //log('RewardedInterstitialAd: $ad onAdFailedToShowFullScreenContent: $error');
            showSnackBar(
              context,
              'There is an error connection, wait for load new Reward Ad.',
            );
            ad.dispose();
            createRewardedInterstitialAd();
          },
      onAdImpression: (RewardedInterstitialAd ad) {
        //log('RewardedInterstitialAd: $ad impression occurred.'),
      },
    );
    await _rewardedInterstitialAd!.show(onUserEarnedReward: onUserEarnedReward);
    _rewardedInterstitialAd = null;
  }
}

/* Banner */

class CustomBannerAd extends StatefulWidget {
  const CustomBannerAd({super.key, this.bannerIndex = 0});

  // bannerIndex = 1 => banner in bottom of full Screen image
  final int bannerIndex;

  @override
  State<CustomBannerAd> createState() => _CustomBannerAdState();
}

class _CustomBannerAdState extends State<CustomBannerAd> {
  BannerAd? bannerAd;
  bool isBannerAdLoad = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    bannerAd?.dispose();
    bannerAd = BannerAd(
      adUnitId: widget.bannerIndex == 0 ? mainBannerId : imageBannerId,
      size: AdSize.leaderboard,
      request: const AdRequest(),
      listener: BannerAdListener(
        // Called when an ad is successfully received.
        onAdLoaded: (Ad ad) {
          //log('Banner Ad Loaded!');
          setState(() {
            isBannerAdLoad = true;
          });
        },
        // Called when an ad request failed.
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          // Dispose the ad here to free resources.
          ad.dispose();
          //log('Banner Ad failed to load: $error');
        },
        // Called when an ad opens an overlay that covers the screen.
        onAdOpened: (Ad ad) {
          //log('Banner Ad opened.'),
        },
        // Called when an ad removes an overlay that covers the screen.
        onAdClosed: (Ad ad) {
          //log('Banner Ad closed.'),
        },
        // Called when an impression occurs on the ad.
        onAdImpression: (Ad ad) {
          //log('Banner Ad impression.'),
        },
      ),
    );
    bannerAd!.load();
  }

  @override
  void dispose() {
    super.dispose();
    bannerAd!.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isBannerAdLoad
        ? Container(
            alignment: Alignment.center,
            width: bannerAd!.size.width.toDouble(),
            height: bannerAd!.size.height.toDouble(),
            child: AdWidget(ad: bannerAd!),
          )
        : const SizedBox();
  }
}

/* Inline Adaptive Banner */

class InlineAdpBanner extends StatefulWidget {
  const InlineAdpBanner({super.key});

  @override
  State<InlineAdpBanner> createState() => _InlineAdpBannerState();
}

class _InlineAdpBannerState extends State<InlineAdpBanner> {
  BannerAd? bannerAd;
  bool isBannerAdLoad = false;
  AdSize? _adSize;

  double get _adWidth => MediaQuery.of(context).size.width - (2 * 15.0);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadAd();
  }

  void _loadAd() async {
    // Get an inline adaptive size for the current orientation.
    AdSize size = AdSize.getCurrentOrientationInlineAdaptiveBannerAdSize(
      _adWidth.truncate(),
    );

    bannerAd = BannerAd(
      adUnitId: inlineBannerId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        // Called when an ad is successfully received.
        onAdLoaded: (Ad ad) async {
          //log('InlineBanner Ad Loaded!');
          BannerAd bannerAd = (ad as BannerAd);
          final AdSize? size = await bannerAd.getPlatformAdSize();
          if (size == null) {
            //log('Error: getPlatformAdSize() returned null for $bannerAd');
            return;
          }
          setState(() {
            isBannerAdLoad = true;
            _adSize = size;
          });
        },
        // Called when an ad request failed.
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          // Dispose the ad here to free resources.
          ad.dispose();
          //log('InlineBanner Ad failed to load: $error');
        },
        // Called when an ad opens an overlay that covers the screen.
        onAdOpened: (Ad ad) {
          //log('InlineBanner Ad opened.');
        },
        // Called when an ad removes an overlay that covers the screen.
        onAdClosed: (Ad ad) {
          //log('InlineBanner Ad closed.');
        },
        // Called when an impression occurs on the ad.
        onAdImpression: (Ad ad) {
          //  log('InlineBanner Ad impression.');
        },
      ),
    );
    await bannerAd!.load();
  }

  @override
  void dispose() {
    super.dispose();
    bannerAd!.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isBannerAdLoad
        ? Container(
            alignment: Alignment.center,
            width: _adWidth,
            height: _adSize!.height.toDouble(),
            child: AdWidget(ad: bannerAd!),
          )
        : const SizedBox();
  }
}
