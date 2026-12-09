import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txns = [
      {'title': 'Jio Prepaid • 9876543210', 'amt': '₹299', 'status': 'Success'},
      {'title': 'Airtel DTH • 30291827', 'amt': '₹350', 'status': 'Success'},
      {'title': 'Wallet Top-up (UPI)', 'amt': '+₹500', 'status': 'Credited'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Transaction History')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: txns.length,
        itemBuilder: (_, i) {
          final t = txns[i];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.check, color: Colors.green)),
              title: Text(t['title']!),
              subtitle: Text(t['status']!),
              trailing: Text(t['amt']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }
}
