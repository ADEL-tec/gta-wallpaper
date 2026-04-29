/* Admob */
import 'package:flutter/material.dart';

/// // app: ca-app-pub-3482351105594821~1059169833
/// Original ///
String mainBannerId = 'ca-app-pub-3482351105594821/1372663472';
String inlineBannerId = 'ca-app-pub-3482351105594821/8920158610';
String imageBannerId = 'ca-app-pub-3482351105594821/5897359704';
String imageInterstitialId = 'ca-app-pub-3482351105594821/6005170912';
String buttonInterstitialId = 'ca-app-pub-3482351105594821/2494173453';
String rewardInterstitialId = 'ca-app-pub-3482351105594821/4692089248';
String appOpenId = 'ca-app-pub-3482351105594821/1644303827';

/// TEST ///
// final testOpenId = "ca-app-pub-3940256099942544/9257395921";
// final testInterstitialId = "ca-app-pub-3940256099942544/1033173712";
// final testBannerId = "ca-app-pub-3940256099942544/9214589741";
// final testRewardInterId = "ca-app-pub-3940256099942544/5354046379";
// //
// String mainBannerId = testBannerId;
// String inlineBannerId = testBannerId;
// String imageBannerId = testBannerId;
// String imageInterstitialId = testInterstitialId;
// String buttonInterstitialId = testInterstitialId;
// String rewardInterstitialId = testRewardInterId;
// String appOpenId = testOpenId;

void showSnackBar(
  BuildContext context,
  String content, {
  SnackBarAction? action,
  Color backgroundColor = Colors.blue,
  Color textColor = Colors.white,
}) {
  SnackBar snackBar = SnackBar(
    content: Text(
      content,
      textAlign: TextAlign.center,
      style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
    ),
    backgroundColor: backgroundColor,
    action: action,
  );
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
