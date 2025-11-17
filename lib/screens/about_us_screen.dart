import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Icon(
              Icons.spa,
              color: Color(0xFF20DF60),
              size: 80,
            ),
            const SizedBox(height: 20),
            const Text(
              'Azkar',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your companion for daily spiritual connection.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            _buildInfoCard('Our Mission',
                'To provide a simple, beautiful, and accessible way for Muslims to connect with their daily remembrances and find peace in their spiritual practice. We aim to create a tool that seamlessly integrates into your day, fostering a consistent and meaningful relationship with Allah.'),
            _buildInfoCard('Our Vision',
                'We envision a world where every Muslim feels closer to their faith through the power of remembrance. Our goal is to expand Azkar with more beneficial features, languages, and resources, building a global community centered on spiritual growth and mindfulness.'),
            const SizedBox(height: 30),
            const Text(
              'The Team',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTeamMember('Aisha Khan', 'Lead Developer'),
                _buildTeamMember('Omar Ahmed', 'UI/UX Designer'),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTeamMember('Fatima Ali', 'Content & Research'),
                _buildTeamMember('Yusuf Ibrahim', 'Project Manager'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF20DF60),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamMember(String name, String role) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 40,
          backgroundColor: Colors.grey,
        ),
        const SizedBox(height: 10),
        Text(
          name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          role,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}
