import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Profile')), body: ListView(padding: const EdgeInsets.all(16), children: [
      const CircleAvatar(radius: 42, child: Icon(Icons.person, size: 48)), const SizedBox(height: 14),
      const Center(child: Text('ParkFinder User', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
      const SizedBox(height: 24),
      const ListTile(leading: Icon(Icons.person_outline), title: Text('Personal information')),
      const ListTile(leading: Icon(Icons.notifications_outlined), title: Text('Notifications')),
      const ListTile(leading: Icon(Icons.help_outline), title: Text('Help & support')),
      const ListTile(leading: Icon(Icons.settings_outlined), title: Text('Settings')),
      const ListTile(leading: Icon(Icons.store_outlined), title: Text('Parking owner portal')),
    ]));
  }
}
