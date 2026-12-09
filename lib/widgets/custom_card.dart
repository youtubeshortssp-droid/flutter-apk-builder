import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String title, subtitle;
  const CustomCard({super.key, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(subtitle)),
    );
  }
}