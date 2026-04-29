import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/admob_provider.dart';
import '../providers/favorite_provider.dart';
import 'home.dart';

class SplashScreen extends StatelessWidget {
  static const routeName = '/';
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<FavoriteProvider>(context, listen: false).fetchFavorites();
    final admobApi = Provider.of<AdmobProvider>(context, listen: false);
    admobApi.loadAds();

    Future.delayed(const Duration(seconds: 5), () {
      admobApi.showAppOpenAd(() {
        Navigator.pushNamedAndRemoveUntil(
          context,
          HomePage.routeName,
          (_) => false,
        );
      });
    });

    return Scaffold(
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          clipBehavior: Clip.antiAlias,
          child: Image.asset('assets/icon.png'),
        ),
      ),
    );
  }
}
