import 'package:flutter/material.dart';
import '../widgets/lottie_pulse.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String _selectedChip = 'Text Pro';
  int _animCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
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
                      const Text('Edit Profile', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Update your display name, bio, and preferred captcha mode.', style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Display Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                filled: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Bio / Tagline',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                filled: true,
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(label: const Text('Text Pro'), selected: _selectedChip == 'Text Pro', onSelected: (_) => setState(() => _selectedChip = 'Text Pro')),
              ChoiceChip(label: const Text('Math Pro'), selected: _selectedChip == 'Math Pro', onSelected: (_) => setState(() => _selectedChip = 'Math Pro')),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.2))),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.bolt)),
              title: const Text('Profile Sync', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Instant local & cloud update'),
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              setState(() => _animCount++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Save Profile • Action #$_animCount')),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Save Profile'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }
}
