import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context); // trở về login
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(user["image"]),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "${user['firstName']} ${user['lastName']}",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(height: 30),

            info("Email", user["email"]),
            info("Phone", user["phone"]),
            info("Birth Date", user["birthDate"]),
            info("Gender", user["gender"]),
            info("Blood Group", user["bloodGroup"]),
            info("Height", "${user["height"]} cm"),
            info("Weight", "${user["weight"]} kg"),
            info("Eye Color", user["eyeColor"]),
            info("Hair Color", user["hair"]["color"]),
            info("Hair Type", user["hair"]["type"]),
            info("IP", user["ip"]),
          ],
        ),
      ),
    );
  }

  Widget info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            "$label:",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
