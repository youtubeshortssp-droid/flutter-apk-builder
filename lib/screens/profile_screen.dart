import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text('Satyam Kumar'), subtitle: Text('Refer Code: RECHARGE50')),
          Divider(),
          ListTile(leading: Icon(Icons.support_agent), title: Text('24x7 Help & Support')),
          ListTile(leading: Icon(Icons.security), title: Text('App PIN & Security')),
          ListTile(leading: Icon(Icons.info_outline), title: Text('Version 1.0.0 (Built with DartForge)')),
        ],
      ),
    );
  }
}
