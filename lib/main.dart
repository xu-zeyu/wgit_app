import 'package:flutter/material.dart';
import 'package:wgit_app/pages/root_page/RootPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WgNews',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0XFF1965FB)),
        appBarTheme: AppBarTheme(
          surfaceTintColor: Colors.transparent,
        )
      ),
      home: RootPage(),
    );
  }
}
