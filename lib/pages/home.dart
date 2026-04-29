import 'package:flutter/material.dart';
import 'package:gta_wallpaper/pages/categories.dart';
import 'package:gta_wallpaper/pages/favorite.dart';
import 'package:gta_wallpaper/pages/image_details.dart';
import 'package:provider/provider.dart';

import '../data/values.dart';
import '../providers/admob_provider.dart';
import '../providers/favorite_provider.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/home';
  const HomePage({super.key});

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
                      "Explore",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  const CustomBannerAd(),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 5,
                        crossAxisSpacing: 5,
                        childAspectRatio: 3 / 5,
                      ),
                      itemCount: Values.images.length,
                      itemBuilder: (ctx, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              ImageDetailsPage.routeName,
                              arguments: Values.images[index],
                            );
                          },
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Image.network(
                                    Values.images[index].imageUrl,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  bottom: 5,
                                  right: 5,
                                  child: Consumer<FavoriteProvider>(
                                    builder:
                                        (context, favoriteProvider, child) {
                                          final isFavorite = favoriteProvider
                                              .isFavorite(
                                                Values.images[index].id,
                                              );
                                          Values.images[index].isFavorite =
                                              isFavorite;
                                          return InkWell(
                                            onTap: () {
                                              Provider.of<AdmobProvider>(
                                                context,
                                                listen: false,
                                              ).showButtonInterstitialAd();
                                              Values.images[index]
                                                  .toggleFavorite(context);
                                            },
                                            child: CircleAvatar(
                                              child: Icon(
                                                Icons.favorite,
                                                color: isFavorite
                                                    ? Colors.red
                                                    : null,
                                              ),
                                            ),
                                          );
                                        },
                                  ),
                                ),
                              ],
                            ),
                          ),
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
                      onTap: () {},
                      child: CircleAvatar(child: Icon(Icons.explore)),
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
                      onTap: () {
                        Navigator.pushNamed(context, FavoritePage.routeName);
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.favorite),
                      ),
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
