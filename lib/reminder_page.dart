import 'package:flutter/material.dart';

class ReminderPage extends StatefulWidget {
  const ReminderPage({super.key});

  @override
  State<ReminderPage> createState() => _ReminderPageState();
}

class _ReminderPageState extends State<ReminderPage> {
  final List<Map<String, String>> _reminders = [
    {'title': 'Mom\'s Birthday', 'date': '2023-12-15'},
    {'title': 'Anniversary', 'date': '2024-01-20'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: _reminders.isEmpty
          ? const Center(child: Text("No reminders yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reminders.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.notifications_active,
                      color: Colors.blue,
                    ),
                    title: Text(_reminders[index]['title']!),
                    subtitle: Text(_reminders[index]['date']!),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          _reminders.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Logic to add reminder would go here
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Add Reminder feature coming soon")),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
