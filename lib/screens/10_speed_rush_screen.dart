import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class SpeedRushScreen extends StatefulWidget {
  const SpeedRushScreen({super.key});
  @override
  State<SpeedRushScreen> createState() => _SpeedRushScreenState();
}

class _SpeedRushScreenState extends State<SpeedRushScreen> {
  String _selectedChip = '60 Seconds';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('60s Speed Rush'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const AnimatedLottieBadge(asset: 'assets/lottie/trophy.json', size: 62),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('60s Speed Rush', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Solve as many captchas as possible in 60 seconds!', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(label: const Text('60 Seconds'), selected: _selectedChip == '60 Seconds', onSelected: (_) => setState(() => _selectedChip = '60 Seconds')),
              ChoiceChip(label: const Text('120 Seconds'), selected: _selectedChip == '120 Seconds', onSelected: (_) => setState(() => _selectedChip = '120 Seconds')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Best Score', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('34 Captchas / min'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Combo', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('x4 Streak Multiplier'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Start 60s Timer • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Start 60s Timer'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
