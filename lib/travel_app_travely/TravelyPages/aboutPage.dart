import 'package:flutter/material.dart';

class TravelyAboutPage extends StatelessWidget {
  const TravelyAboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Travaly"),
        backgroundColor: Colors.blue.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.indigo,
              child: Icon(Icons.flight_takeoff, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              "Travaly",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Version 1.0.0",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Text(
              "Travaly helps you find your dream travel destinations 🌍.\n"
              "Explore popular places, book your trips, and make your journey easy & enjoyable.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            const Divider(),

            const ListTile(
              leading: Icon(Icons.person, color: Colors.blueAccent),
              title: Text("Developed by: Hamza Tech"),
            ),
            const ListTile(
              leading: Icon(Icons.email, color: Colors.orange),
              title: Text("Email: hbintariq3@travaly.com"),
            ),
            const ListTile(
              leading: Icon(Icons.public, color: Colors.green),
              title: Text("Website: www.travaly.com"),
            ), const ListTile(
              leading: Icon(Icons.call, color: Colors.red),
              title: Text("Phone: +8801327402961"),
            ),

            const Spacer(),

            Text(
              "© 2025 Travaly. All rights reserved.",
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
