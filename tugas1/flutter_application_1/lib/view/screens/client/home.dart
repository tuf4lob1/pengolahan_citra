class LaporanModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int likes;
  final int comments;
  final int views;

  LaporanModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.likes,
    required this.comments,
    required this.views,
  });

  factory LaporanModel.fromJson(Map<String, dynamic> json) {
    return LaporanModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      likes: int.tryParse(json['likes'].toString()) ?? 0,
      comments: int.tryParse(json['comments'].toString()) ?? 0,
      views: int.tryParse(json['views'].toString()) ?? 0,
    );
  }
}
