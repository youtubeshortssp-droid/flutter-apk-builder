import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String _selectedChip = 'Daily';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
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
                      const Text('Leaderboard', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Top CaptchaPro solvers ranked by speed & accuracy.', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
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
              ChoiceChip(label: const Text('Daily'), selected: _selectedChip == 'Daily', onSelected: (_) => setState(() => _selectedChip = 'Daily')),
              ChoiceChip(label: const Text('Weekly'), selected: _selectedChip == 'Weekly', onSelected: (_) => setState(() => _selectedChip = 'Weekly')),
              ChoiceChip(label: const Text('All Time'), selected: _selectedChip == 'All Time', onSelected: (_) => setState(() => _selectedChip = 'All Time')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('#1 Aarav_Dev', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('24,900 XP • 99.4%'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('#2 Priya_UI', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('22,410 XP • 98.9%'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('#3 Satyam_Pro', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('19,850 XP • 98.4%'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Refresh Ranks • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Refresh Ranks'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
