import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class SliderPuzzleScreen extends StatefulWidget {
  const SliderPuzzleScreen({super.key});
  @override
  State<SliderPuzzleScreen> createState() => _SliderPuzzleScreenState();
}

class _SliderPuzzleScreenState extends State<SliderPuzzleScreen> {
  String _selectedChip = 'Smooth Drag';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Slider Puzzle'),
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
                      const Text('Slider Puzzle', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Slide the puzzle piece smoothly into the matching slot.', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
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
              ChoiceChip(label: const Text('Smooth Drag'), selected: _selectedChip == 'Smooth Drag', onSelected: (_) => setState(() => _selectedChip = 'Smooth Drag')),
              ChoiceChip(label: const Text('Precision 99%'), selected: _selectedChip == 'Precision 99%', onSelected: (_) => setState(() => _selectedChip = 'Precision 99%')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Alignment Target', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Drag 0% -> 74% to snap'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Animation', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Elastic spring snap active'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Lock Position • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Lock Position'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
