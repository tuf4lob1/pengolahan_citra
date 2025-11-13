import 'package:flutter_application_1/core/network/api_service.dart';
import 'package:flutter_application_1/core/network/endpoints.dart';
import 'package:flutter_application_1/data/models/article_model.dart';

class ArticleRepository {
  final ApiService _apiService = ApiService();

  Future<List<ArticleModel>> fetchArticles() async {
    final response = await _apiService.get(Endpoints.berita);
    return (response as List)
        .map((e) => ArticleModel.fromJson(e))
        .toList();
  }
}
