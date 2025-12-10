import 'package:flutter/material.dart';


class AccountScreen extends StatelessWidget {
  final VoidCallback logoutCallback;

  const AccountScreen({super.key, required this.logoutCallback});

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
                'Account',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Divider(thickness: 2),
              const SizedBox(height: 30),

              // Profile Picture and Info
              Center(
                child: Column(
                  children: [
                    // Profile picture placeholder
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.deepPurple.shade200,
                      child: const Icon(Icons.person, size: 60, color: Colors.white), 
                    ),
                    const SizedBox(height: 30),

                    // Email Field
                    _buildInfoField('kerbdeleion@gmail.com'),
                    const SizedBox(height: 20),
                    // Phone/Number Field
                    _buildInfoField('099055040805'),
                    const SizedBox(height: 50),

                    // Logout Button (Functional)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: logoutCallback, // Clickable LOGOUT
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Log Out',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget for a Read-only Info Field ---
  Widget _buildInfoField(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}