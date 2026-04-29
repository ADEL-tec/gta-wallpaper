import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/image_model.dart';

class DBHelper {
  static SharedPreferences? prefs;

  static Future<void> _initDB() async {
    // Obtain shared preferences.
    prefs = await SharedPreferences.getInstance();
  }

  static Future<bool> changeFavoriteState(List<ImageModel> favorites) async {
    return await prefs!
        .setStringList(
          'favorite',
          favorites.map<String>((r) => json.encode(r.toMap())).toList(),
        )
        .then((isSuccess) async {
          if (isSuccess) {
            //log('change favorite state SUCCESS!');
            return true;
          }
          return false;
        });
  }

  static Future<List<ImageModel>> getFavorites() async {
    await _initDB();
    final List<String> items = prefs!.getStringList('favorite') ?? [];
    return items
        .map<ImageModel>((item) => ImageModel.fromMap(json.decode(item)))
        .toList();
  }

  static Future<bool> clearFavorite(BuildContext context) async {
    return await prefs!.remove('favorite').then((response) {
      // Provider.of<ImageArgument>(context, listen: false).clearFavorite();
      SnackBar snackBar = const SnackBar(
        content: Text(
          'Favorite list was deleted!',
          textAlign: TextAlign.center,
        ),
        // backgroundColor: kDarkGreen,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return response;
    });
  }
}
