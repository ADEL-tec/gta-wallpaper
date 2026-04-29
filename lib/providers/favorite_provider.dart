import 'package:flutter/foundation.dart';

import '../helper/db_helper.dart';
import '../models/image_model.dart';

class FavoriteProvider with ChangeNotifier {
  List<ImageModel> _favorites = [];

  Future<void> get _getFavorites async {
    _favorites = await DBHelper.getFavorites();
    notifyListeners();
  }

  Future<void> fetchFavorites() async {
    if (_favorites.isEmpty) {
      return await _getFavorites;
    }
  }

  Future<void> refreshFavorite() async {
    //print('Refresh Favorite');
    return await _getFavorites;
  }

  List<ImageModel> get getFavorites {
    return [..._favorites];
  }

  Future<bool> addFavorite(ImageModel recipe) async {
    _favorites.add(recipe);
    //log('add Favorite');
    notifyListeners();
    return await DBHelper.changeFavoriteState(_favorites);
  }

  Future<bool> removeFavorite(ImageModel recipe) async {
    _favorites.remove(recipe);
    //log('remove Favorite');
    notifyListeners();
    return await DBHelper.changeFavoriteState(_favorites);
  }

  bool isFavorite(String id) {
    for (var element in _favorites) {
      //print('isFavorite test: ${element.id == id}');
      if (element.id == id) return true;
    }
    return false;
  }
}
