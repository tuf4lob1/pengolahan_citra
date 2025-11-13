import 'package:flutter/material.dart';
import 'package:flutter_application_1/view_model/article_viewmodel.dart';
import 'package:provider/provider.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ArticleViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Articles')),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: vm.articles.length,
              itemBuilder: (context, index) {
                final article = vm.articles[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(article.imageUrl, width: 50, fit: BoxFit.cover),
                    title: Text(article.title),
                    subtitle: Text('${article.authorName} - ${article.publishedAt}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => vm.getArticles(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
