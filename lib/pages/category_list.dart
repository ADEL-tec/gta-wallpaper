import 'package:flutter/material.dart';
import 'package:gta_wallpaper/models/category_model.dart';
import 'package:provider/provider.dart';

import '../data/values.dart';
import '../providers/admob_provider.dart';
import '../providers/favorite_provider.dart';
import 'image_details.dart';

class CategoryListPage extends StatelessWidget {
  static const routeName = '/category-list';
  const CategoryListPage({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Row(
                children: [
                  IconButton.outlined(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_rounded),
                  ),
                  Text(
                    category.name,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ],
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
                              builder: (context, favoriteProvider, child) {
                                final isFavorite = favoriteProvider.isFavorite(
                                  Values.images[index].id,
                                );
                                Values.images[index].isFavorite = isFavorite;
                                return InkWell(
                                  onTap: () {
                                    Provider.of<AdmobProvider>(
                                      context,
                                      listen: false,
                                    ).showButtonInterstitialAd();
                                    Values.images[index].toggleFavorite(
                                      context,
                                    );
                                  },
                                  child: CircleAvatar(
                                    child: Icon(
                                      Icons.favorite,
                                      color: isFavorite ? Colors.red : null,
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
    );
  }
}
