import 'package:flutter/material.dart';

class TravelySettingsPage extends StatelessWidget {
  const TravelySettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),

          ListTile(
            leading: const Icon(Icons.person, color: Colors.blueAccent),
            title: const Text("Profile"),
            onTap: () {
              // Profile page এ নেবে
            },
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.orange),
            title: const Text("Notifications"),
            trailing: Switch(
              value: true,
              onChanged: (val) {
                // Notification toggle logic
              },
            ),
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.language, color: Colors.green),
            title: const Text("Language"),
            onTap: () {
              // Language settings
            },
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.info, color: Colors.purple),
            title: const Text("About App"),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "Travaly",
                applicationVersion: "1.0.0",
                applicationIcon: const Icon(Icons.flight_takeoff),
                children: [const Text("Travaly - Find Your Dream Location 🌍")],
              );
            },
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: () {
              // লগ আউট এর কাজ
            },
          ),
        ],
      ),
    );
  }
}
