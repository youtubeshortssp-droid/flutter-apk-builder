import 'package:flutter/material.dart';

class PlansScreen extends StatefulWidget {
  const PlansScreen({super.key});

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  String _cat = 'Unlimited';
  final _cats = ['Unlimited', 'Data Packs', 'Annual'];
  final _plans = [
    {'price': '₹239', 'data': '1.5 GB/day', 'val': '28 Days', 'cat': 'Unlimited'},
    {'price': '₹299', 'data': '2 GB/day', 'val': '28 Days', 'cat': 'Unlimited'},
    {'price': '₹666', 'data': '1.5 GB/day', 'val': '84 Days', 'cat': 'Unlimited'},
    {'price': '₹19', 'data': '1 GB Extra', 'val': '1 Day', 'cat': 'Data Packs'},
    {'price': '₹2999', 'data': '2.5 GB/day', 'val': '365 Days', 'cat': 'Annual'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _plans.where((p) => p['cat'] == _cat).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Select Plan')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              children: _cats.map((c) => ChoiceChip(
                label: Text(c),
                selected: _cat == c,
                onSelected: (_) => setState(() => _cat = c),
              )).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final p = filtered[i];
                return Card(
                  child: ListTile(
                    title: Text('${p['price']} • ${p['data']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Validity: ${p['val']} • Unlimited Calls'),
                    trailing: FilledButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Recharge ${p['price']} Successful!')),
                        );
                      },
                      child: const Text('Pay'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
