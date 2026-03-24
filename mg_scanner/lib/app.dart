import 'package:flutter/material.dart';
import 'features/scanner/view/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart QR Router',
      debugShowCheckedModeBanner: false,

      /// 🎨 Theme
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),

      /// 🚀 Initial Screen
      home: const HomeScreen(),
    );
  }
}