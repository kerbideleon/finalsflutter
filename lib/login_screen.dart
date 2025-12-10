import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback loginCallback;

  const LoginScreen({super.key, required this.loginCallback});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // State to toggle between Login and Register tabs
  bool isLoginSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Placeholder for the top menu icon
              const Icon(Icons.menu, size: 30),
              const SizedBox(height: 50),

              // Login/Register Tab Bar
              Row(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => isLoginSelected = true),
                    child: Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: isLoginSelected ? Colors.deepPurple : Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(width: 30),
                  GestureDetector(
                    onTap: () => setState(() => isLoginSelected = false),
                    child: Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: isLoginSelected ? Colors.grey : Colors.deepPurple,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),

              // Content based on the selected tab
              isLoginSelected ? _buildLoginFields() : _buildRegisterFields(),
              const SizedBox(height: 30),

              // Action button - functional only for Login
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isLoginSelected ? widget.loginCallback : null, // Clickable LOGIN
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isLoginSelected ? Colors.deepPurple : Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    isLoginSelected ? 'Login' : 'Continue',
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Login Fields (iPhone 16 Pro Max - 3) ---
  Widget _buildLoginFields() {
    return Column(
      children: [
        _buildInputField(
          'User Name',
          Icons.person,
          'User Name',
        ),
        const SizedBox(height: 20),
        _buildInputField(
          'Password',
          Icons.lock,
          'Password',
          isPassword: true,
        ),
      ],
    );
  }

  // --- Register Fields (iPhone 16 Pro Max - 4) ---
  Widget _buildRegisterFields() {
    return Column(
      children: [
        _buildInputField('First Name', null, 'First Name'),
        const SizedBox(height: 20),
        _buildInputField('Last Name', null, 'Last Name'),
        const SizedBox(height: 20),
        _buildInputField('Account Number', null, 'Account Number'),
        const SizedBox(height: 20),
        _buildInputField('Password', null, 'Password', isPassword: true),
        const SizedBox(height: 10),
        // Checkbox and Forgot Password link from the design
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Checkbox(value: true, onChanged: (v) {}, activeColor: Colors.deepPurple),
                const Text('Keep me signed in'),
              ],
            ),
            const Text(
              'Forgot Password',
              style: TextStyle(color: Colors.deepPurple),
            ),
          ],
        ),
      ],
    );
  }

  // --- Reusable Input Field Widget ---
  Widget _buildInputField(
    String label,
    IconData? icon,
    String hint, {
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label from design is subtle, but good for context
        // const Text(
        //   'User Name',
        //   style: TextStyle(fontSize: 16, color: Colors.grey),
        // ),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            prefixIcon: icon != null ? Icon(icon, color: Colors.deepPurple) : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
          ),
        ),
      ],
    );
  }
}