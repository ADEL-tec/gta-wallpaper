import 'package:flutter/material.dart';
import 'package:gta_wallpaper/pages/categories.dart';
import 'package:gta_wallpaper/pages/home.dart';
import 'package:provider/provider.dart';

import '../providers/admob_provider.dart';
import '../providers/favorite_provider.dart';
import 'image_details.dart';

class FavoritePage extends StatelessWidget {
  static const routeName = '/favorite';
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 25,
                    ),
                    child: Text(
                      "Favorite",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Consumer<FavoriteProvider>(
                      builder: (context, favoriteProvider, child) => Text(
                        '${favoriteProvider.getFavorites.length.toString()} Images',
                      ),
                    ),
                  ),
                  const CustomBannerAd(),

                  Expanded(
                    child: Consumer<FavoriteProvider>(
                      builder: (context, favoriteProvider, child) {
                        final favorites = favoriteProvider.getFavorites;
                        if (favorites.isEmpty) {
                          return SizedBox(
                            height: 200,
                            child: const Center(child: Text('No Favorites.')),
                          );
                        }
                        return GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 5,
                                crossAxisSpacing: 5,
                                childAspectRatio: 3 / 5,
                              ),
                          itemCount: favorites.length,
                          itemBuilder: (ctx, index) {
                            final image = favorites[index];
                            final isFavorite = favoriteProvider.isFavorite(
                              image.id,
                            );
                            image.isFavorite = isFavorite;
                            return GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  ImageDetailsPage.routeName,
                                  arguments: image,
                                );
                              },
                              child: Card(
                                clipBehavior: Clip.antiAlias,
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: Image.network(
                                        image.imageUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 5,
                                      right: 5,
                                      child: IconButton.filled(
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.favorite,
                                          color: isFavorite ? Colors.red : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 5,
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, HomePage.routeName);
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.explore),
                      ),
                    ),
                    SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, CategoriesPage.routeName);
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.filter_rounded),
                      ),
                    ),
                    SizedBox(width: 5),
                    InkWell(
                      onTap: () {},
                      child: CircleAvatar(child: Icon(Icons.favorite)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
