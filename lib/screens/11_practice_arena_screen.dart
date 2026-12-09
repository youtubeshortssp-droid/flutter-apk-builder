import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class PracticeArenaScreen extends StatefulWidget {
  const PracticeArenaScreen({super.key});
  @override
  State<PracticeArenaScreen> createState() => _PracticeArenaScreenState();
}

class _PracticeArenaScreenState extends State<PracticeArenaScreen> {
  String _selectedChip = 'Curved Fonts';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice Arena'),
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
                const AnimatedLottieBadge(asset: 'assets/lottie/success.json', size: 62),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Practice Arena', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Zero-pressure mode to master tricky fonts and distorted letters.', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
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
              ChoiceChip(label: const Text('Curved Fonts'), selected: _selectedChip == 'Curved Fonts', onSelected: (_) => setState(() => _selectedChip = 'Curved Fonts')),
              ChoiceChip(label: const Text('Noisy BG'), selected: _selectedChip == 'Noisy BG', onSelected: (_) => setState(() => _selectedChip = 'Noisy BG')),
              ChoiceChip(label: const Text('Rotated'), selected: _selectedChip == 'Rotated', onSelected: (_) => setState(() => _selectedChip = 'Rotated')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Accuracy Target', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('95%+ Recommended'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Start Practice • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Start Practice'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
