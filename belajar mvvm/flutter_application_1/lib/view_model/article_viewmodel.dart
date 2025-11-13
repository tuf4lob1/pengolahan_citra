import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/models/article_model.dart';
import 'package:flutter_application_1/data/repository/article_repository.dart';

class ArticleViewModel extends ChangeNotifier {
  final ArticleRepository _repository = ArticleRepository();

  List<ArticleModel> articles = [];
  bool isLoading = false;

  Future<void> getArticles() async {
    isLoading = true;
    notifyListeners();

    try {
      articles = await _repository.fetchArticles();
    } catch (e) {
      debugPrint('Error: $e');
    }

    isLoading = false;
    notifyListeners();
  }
}
