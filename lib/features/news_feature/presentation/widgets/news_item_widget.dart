import 'package:flutter/material.dart';
import 'package:p_132/features/news_feature/data/models/news_model.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsItemWidget extends StatelessWidget {
  const NewsItemWidget({super.key, required this.item});
  final NewsModel item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        var uri  = Uri.parse(item.sourceUrl);
        launchUrl(uri);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          width: double.maxFinite,
          child: Stack(
            children: [
              Image.network(
                item.imageUrl??"",
                alignment: Alignment.center,
                width: double.maxFinite,
                fit: BoxFit.fill,
                errorBuilder: (context, error, stackTrace) {
                  return Align(
                      alignment: Alignment.center,
                      child: Icon(Icons.broken_image,size: 150,));
                },
              ),
              Positioned(
                right: 10,
                top: 10,
                child: IconButton(
                  onPressed: () {
                    SharePlus.instance.share(
                        ShareParams(
                            title: 'take this',
                            uri: Uri.parse(item.sourceUrl))
                    );
                  },
                  icon: Icon(Icons.share, color: Colors.white),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  width: double.maxFinite,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                  ),
                  child: Text(
                    item.title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
