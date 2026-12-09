import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const DartForgeApp());

class DartForgeApp extends StatelessWidget {
  const DartForgeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DartFree App',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF4f46e5),
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}