import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LunchMenuApp());
}

class LunchMenuApp extends StatelessWidget {
  const LunchMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '점심 메뉴 추천',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
