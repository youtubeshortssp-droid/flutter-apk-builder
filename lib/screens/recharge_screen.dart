import 'package:flutter/material.dart';
import 'plans_screen.dart';

class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key});

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen> {
  final _phoneCtrl = TextEditingController(text: '9876543210');
  String _operator = 'Jio';
  final _ops = ['Jio', 'Airtel', 'Vi', 'BSNL'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mobile Recharge')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Mobile Number',
                prefixText: '+91 ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: _ops.map((op) => ChoiceChip(
                label: Text(op),
                selected: _operator == op,
                onSelected: (_) => setState(() => _operator = op),
              )).toList(),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              icon: const Icon(Icons.list_alt),
              label: const Text('Select Recharge Plan'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlansScreen())),
            ),
          ],
        ),
      ),
    );
  }
}
