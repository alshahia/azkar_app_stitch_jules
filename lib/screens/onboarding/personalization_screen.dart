import 'package:azkar_app/screens/main_screen.dart';
import 'package:flutter/material.dart';

class PersonalizationScreen extends StatefulWidget {
  const PersonalizationScreen({super.key});

  @override
  State<PersonalizationScreen> createState() => _PersonalizationScreenState();
}

class _PersonalizationScreenState extends State<PersonalizationScreen> {
  String _selectedLanguage = 'English';
  double _fontSize = 3.0;
  bool _enableReminders = true;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 5, minute: 30);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalize Your Experience'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('Azkar Language',
                  'Choose your preferred language for text and translation.'),
              _buildLanguageSelector(),
              _buildSectionHeader(
                  'Font Size', 'Adjust for comfortable reading.'),
              _buildFontSizeSelector(),
              _buildSectionHeader(
                  'Daily Reminder', 'Get a notification to read your daily Azkar.'),
              _buildReminderOptions(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF20DF60),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const MainScreen()),
            );
          },
          child: const Text(
            'Save & Start Journey',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildLanguageSelector() {
    return Row(
      children: [
        Expanded(
          child: RadioListTile<String>(
            title: const Text('Arabic'),
            value: 'Arabic',
            groupValue: _selectedLanguage,
            onChanged: (value) {
              setState(() {
                _selectedLanguage = value!;
              });
            },
          ),
        ),
        Expanded(
          child: RadioListTile<String>(
            title: const Text('English'),
            value: 'English',
            groupValue: _selectedLanguage,
            onChanged: (value) {
              setState(() {
                _selectedLanguage = value!;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFontSizeSelector() {
    return Column(
      children: [
        Text(
          'سبحان الله',
          style: TextStyle(fontSize: 12.0 + _fontSize * 4.0),
        ),
        Slider(
          value: _fontSize,
          min: 1,
          max: 5,
          divisions: 4,
          label: _fontSize.round().toString(),
          onChanged: (value) {
            setState(() {
              _fontSize = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildReminderOptions() {
    return Column(
      children: [
        SwitchListTile(
          title: const Text('Enable Reminders'),
          value: _enableReminders,
          onChanged: (value) {
            setState(() {
              _enableReminders = value;
            });
          },
        ),
        ListTile(
          title: const Text('Reminder Time'),
          trailing: TextButton(
            onPressed: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: _reminderTime,
              );
              if (time != null) {
                setState(() {
                  _reminderTime = time;
                });
              }
            },
            child: Text(_reminderTime.format(context)),
          ),
        ),
        ListTile(
          title: const Text('Notification Sound'),
          trailing: TextButton(
            onPressed: () {
              // Open sound picker
            },
            child: const Text('Adhan'),
          ),
        ),
      ],
    );
  }
}
