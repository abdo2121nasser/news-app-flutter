class NewsModel {
  String title;
  String? imageUrl;
  String sourceUrl;

  NewsModel({
    required this.title,
    required this.imageUrl,
    required this.sourceUrl,
  });

  factory NewsModel.fromJson({required Map<String, dynamic> json}) {
    return NewsModel(
      title: json['title'],
      imageUrl: '${json['urlToImage']}',
      sourceUrl: json['url'],
    );
  }
}
