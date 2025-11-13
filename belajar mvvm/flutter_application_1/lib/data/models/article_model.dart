class ArticleModel {
  final String id;
  final String title;
  final String imageUrl;
  final String publishedAt;
  final String authorName;

  ArticleModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.publishedAt,
    required this.authorName,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'],
      title: json['title'],
      imageUrl: json['imageUrl'],
      publishedAt: json['publishedAt'],
      authorName: json['authorName'],
    );
  }
}
