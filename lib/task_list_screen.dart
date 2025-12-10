import 'package:flutter/material.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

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
              // Title
              const Text(
                'My Task List',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Divider(thickness: 2),
              const SizedBox(height: 30),

              // Task List
              _buildTaskRow('Eat'),
              _buildTaskRow('Sleep'),
              _buildTaskRow('Running'),
              const SizedBox(height: 50),

              // Add New Task Button
              Center(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Action for adding a new task
                    },
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text(
                      'Add New Task',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade500,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget for a Task Row with Checkbox ---
  Widget _buildTaskRow(String name) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Row(
        children: [
          // Custom checkbox style from the design
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.deepPurple, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(Icons.check, size: 20, color: Colors.deepPurple), // Mocked as checked
            ),
          ),
          const SizedBox(width: 20),
          Text(
            name,
            style: const TextStyle(fontSize: 22),
          ),
        ],
      ),
    );
  }
}