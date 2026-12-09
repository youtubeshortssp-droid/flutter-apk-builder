import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class ImageCaptchaScreen extends StatefulWidget {
  const ImageCaptchaScreen({super.key});
  @override
  State<ImageCaptchaScreen> createState() => _ImageCaptchaScreenState();
}

class _ImageCaptchaScreenState extends State<ImageCaptchaScreen> {
  String _selectedChip = 'Traffic Lights';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Grid Captcha'),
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
                      const Text('Image Grid Captcha', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Select all tiles matching Traffic Lights or Crosswalks.', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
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
              ChoiceChip(label: const Text('Traffic Lights'), selected: _selectedChip == 'Traffic Lights', onSelected: (_) => setState(() => _selectedChip = 'Traffic Lights')),
              ChoiceChip(label: const Text('Buses'), selected: _selectedChip == 'Buses', onSelected: (_) => setState(() => _selectedChip = 'Buses')),
              ChoiceChip(label: const Text('Crosswalks'), selected: _selectedChip == 'Crosswalks', onSelected: (_) => setState(() => _selectedChip = 'Crosswalks')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Tile Grid 3x3', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Tap matching visual blocks'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Bonus XP', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('+25 XP per clean solve'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Verify Selection • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Verify Selection'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
