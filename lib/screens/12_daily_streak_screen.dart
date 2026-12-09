import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class DailyStreakScreen extends StatefulWidget {
  const DailyStreakScreen({super.key});
  @override
  State<DailyStreakScreen> createState() => _DailyStreakScreenState();
}

class _DailyStreakScreenState extends State<DailyStreakScreen> {
  String _selectedChip = 'Mon';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Streak'),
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
                      const Text('Daily Streak', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Keep solving every day to unlock animated golden trophies.', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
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
              ChoiceChip(label: const Text('Mon'), selected: _selectedChip == 'Mon', onSelected: (_) => setState(() => _selectedChip = 'Mon')),
              ChoiceChip(label: const Text('Tue'), selected: _selectedChip == 'Tue', onSelected: (_) => setState(() => _selectedChip = 'Tue')),
              ChoiceChip(label: const Text('Wed'), selected: _selectedChip == 'Wed', onSelected: (_) => setState(() => _selectedChip = 'Wed')),
              ChoiceChip(label: const Text('Thu'), selected: _selectedChip == 'Thu', onSelected: (_) => setState(() => _selectedChip = 'Thu')),
              ChoiceChip(label: const Text('Fri'), selected: _selectedChip == 'Fri', onSelected: (_) => setState(() => _selectedChip = 'Fri')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Current Streak', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('12 Days Active'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Next Milestone', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('14 Days -> +500 XP'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Claim Daily XP • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Claim Daily XP'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
