// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';

class ImageModel {
  final String id;
  final String imageUrl;
  bool? isFavorite;

  ImageModel({required this.id, required this.imageUrl, this.isFavorite});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
    };
  }

  factory ImageModel.fromMap(Map<String, dynamic> map) {
    return ImageModel(
      id: map['id'] as String,
      imageUrl: map['imageUrl'] as String,

      isFavorite: map['isFavorite'] != null ? map['isFavorite'] as bool : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ImageModel.fromJson(String source) =>
      ImageModel.fromMap(json.decode(source) as Map<String, dynamic>);

  Future<void> toggleFavorite(BuildContext context) async {
    //var msg = '';
    if (isFavorite != null && isFavorite == true) {
      // remove favorite
      isFavorite = false;
      await Provider.of<FavoriteProvider>(
        context,
        listen: false,
      ).removeFavorite(this);
      //msg = 'Remove recipe from favorite.';
    } else {
      // insert favorite
      isFavorite = true;
      await Provider.of<FavoriteProvider>(
        context,
        listen: false,
      ).addFavorite(this);
      //msg = 'Add recipe to favorite.';
    }
    // SnackBar snackBar = SnackBar(
    //   content: Text(msg, textAlign: TextAlign.center),
    //   backgroundColor: kDarkGreen,
    // );
    // ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
