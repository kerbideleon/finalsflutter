import 'package:flutter/material.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top menu icon
              const Icon(Icons.menu, size: 30),
              const SizedBox(height: 40),
              // Dashboard Title
              const Text(
                'Dashboard',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Divider(thickness: 2),
              const SizedBox(height: 20),

              // Daily Task & Completed Stats (Boxes)
              Row(
                children: [
                  _buildStatBox('Daily Task', '12', Colors.green.shade400),
                  const SizedBox(width: 20),
                  _buildStatBox('Completed', '50%', Colors.deepPurple.shade400),
                ],
              ),
              const SizedBox(height: 40),

              // Today's Task Section
              const Text(
                "Today's Task",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Divider(thickness: 1),
              const SizedBox(height: 10),

              // Task List
              _buildTaskItem('Eat', '12pm'),
              _buildTaskItem('Sleep', '10pm'),
              _buildTaskItem('Running', '7am'),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget for the Status Boxes ---
  Widget _buildStatBox(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.deepPurple.shade100),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, color: color),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget for a Single Task Item ---
  Widget _buildTaskItem(String name, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // Placeholder for a checkbox/status indicator
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.deepPurple),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: 15),
              Text(
                name,
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}