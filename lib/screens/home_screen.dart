import 'package:flutter/material.dart';
import 'plans_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {'icon': Icons.phone_android, 'label': 'Prepaid'},
      {'icon': Icons.tv, 'label': 'DTH'},
      {'icon': Icons.electric_bolt, 'label': 'Electricity'},
      {'icon': Icons.directions_car, 'label': 'FASTag'},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('RechargePro', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF06B6D4)]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Wallet Balance', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                const Text('₹1,450.00', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                FilledButton.tonal(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlansScreen())),
                  child: const Text('Browse Best Plans'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Quick Services', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            children: services.map((s) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 24, child: Icon(s['icon'] as IconData)),
                const SizedBox(height: 6),
                Text(s['label'] as String, style: const TextStyle(fontSize: 12)),
              ],
            )).toList(),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.local_offer)),
              title: const Text('Flat ₹30 Cashback'),
              subtitle: const Text('On first Jio/Airtel recharge of ₹239+'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlansScreen())),
            ),
          ),
        ],
      ),
    );
  }
}
