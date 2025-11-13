import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/screens/splash_screen/splash_1.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/viewmodels/laporan_viewmodel.dart';
import 'package:flutter_application_1/view/screens/main_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LaporanViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Splash1Screen (),
    );
  }
}
