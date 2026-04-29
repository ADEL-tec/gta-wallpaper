import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:provider/provider.dart';

import '../data/constant.dart';
import '../models/image_model.dart';
import '../providers/admob_provider.dart';
import '../providers/favorite_provider.dart';

class ImageDetailsPage extends StatefulWidget {
  static const routeName = '/image-details';
  const ImageDetailsPage({super.key});

  @override
  State<ImageDetailsPage> createState() => _ImageDetailsPageState();
}

class _ImageDetailsPageState extends State<ImageDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final image = ModalRoute.of(context)!.settings.arguments as ImageModel;
    print(image.imageUrl);
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Center(
                  child: Image.network(image.imageUrl, fit: BoxFit.contain),
                ),
                Positioned(
                  top: 5,
                  left: 5,
                  child: SafeArea(
                    child: IconButton.filled(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 5,
                  child: SafeArea(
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
                              Provider.of<AdmobProvider>(
                                context,
                                listen: false,
                              ).showRewardInterstitial(
                                context,
                                ((p0, p1) => download(image)),
                              );
                            },
                            child: CircleAvatar(child: Icon(Icons.download)),
                          ),
                          SizedBox(width: 5),
                          Consumer<FavoriteProvider>(
                            builder: (context, favoriteProvider, child) {
                              final isFavorite = favoriteProvider.isFavorite(
                                image.id,
                              );
                              image.isFavorite = isFavorite;
                              return InkWell(
                                onTap: () {
                                  Provider.of<AdmobProvider>(
                                    context,
                                    listen: false,
                                  ).showButtonInterstitialAd();
                                  image.toggleFavorite(context);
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
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const CustomBannerAd(bannerIndex: 1),
        ],
      ),
    );
  }

  Future<void> download(ImageModel image) async {
    try {
      final imageName = image.id.toString();
      FileDownloader.downloadFile(
        url: image.imageUrl,
        name: "gta-wallpaper-$imageName",
        subPath: "GTAWallpaper",
        notificationType: NotificationType.all,
        onProgress: (fileName, progress) {
          //showSnackBar(context, 'Image "$imageName" HAS PROGRESS $progress');
          //print('Image "$imageName" HAS PROGRESS $progress');
        },
        onDownloadCompleted: (String path) {
          showSnackBar(context, 'Image "$imageName" Downloaded');
          //print('FILE DOWNLOADED TO PATH: $path');
        },
        onDownloadError: (String error) {
          showSnackBar(context, 'DOWNLOAD ERROR', backgroundColor: Colors.red);
          //print('DOWNLOAD ERROR: $error');
        },
      );
      FileDownloader.setLogEnabled(false);
      FileDownloader.setMaximumParallelDownloads(10);
    } on PlatformException catch (_) {
      showSnackBar(context, 'DOWNLOAD ERROR', backgroundColor: Colors.red);
      //print(error);
    }
  }
}
