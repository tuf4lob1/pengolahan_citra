import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/article_screen/article_screen.dart';
import 'package:flutter_application_1/view_model/article_viewmodel.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ArticleViewModel()..getArticles()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ArticleScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
