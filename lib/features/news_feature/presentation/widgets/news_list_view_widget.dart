import 'package:flutter/material.dart';
import 'package:p_132/features/news_feature/data/models/news_model.dart';

import 'news_item_widget.dart';

class NewsListViewWidget extends StatelessWidget {
  const NewsListViewWidget({super.key, required this.items});
  final List<NewsModel> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemBuilder: (context, index) => NewsItemWidget(item: items[index],),
      separatorBuilder: (context, index) => SizedBox(height: 10),
      itemCount: items.length,
    );
  }
}
