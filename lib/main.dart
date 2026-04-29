import 'package:flutter/material.dart';
import 'package:gta_wallpaper/pages/categories.dart';
import 'package:provider/provider.dart';

import 'models/category_model.dart';
import 'pages/category_list.dart';
import 'pages/favorite.dart';
import 'pages/home.dart';
import 'pages/image_details.dart';
import 'pages/splash_screen.dart';
import 'providers/admob_provider.dart';
import 'providers/favorite_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<FavoriteProvider>(
          create: (context) => FavoriteProvider(),
        ),
        ChangeNotifierProvider<AdmobProvider>(
          create: (context) => AdmobProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'GTA Wallpapers',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: "Ubuntu",
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: '/',
        routes: {
          SplashScreen.routeName: (context) => SplashScreen(),
          HomePage.routeName: (context) => HomePage(),
          ImageDetailsPage.routeName: (context) => ImageDetailsPage(),
          FavoritePage.routeName: (context) => FavoritePage(),
          CategoriesPage.routeName: (context) => CategoriesPage(),
        },
        onGenerateRoute: (initialRoute) {
          if (initialRoute.name == CategoryListPage.routeName) {
            final args = initialRoute.arguments as CategoryModel;
            return MaterialPageRoute(
              builder: (ctx) => CategoryListPage(category: args),
            );
          }
          return null;
        },
      ),
    );
  }
}
