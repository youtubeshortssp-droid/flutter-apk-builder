import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('recharge App')),
      body: const Padding(padding: EdgeInsets.all(16), child: CustomCard(title: 'Welcome to recharge App', subtitle: 'Built in DartForge Flutter Studio.')),
    );
  }
}