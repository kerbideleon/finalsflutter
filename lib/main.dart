import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';
import 'task_list_screen.dart';
import 'account_screen.dart';

void main() {
  runApp(const MyApp());
}

// Define the purple/lavender color seen in the design
const Color kPrimaryColor = Color(0xFFE6D6F4);

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Simple state to determine if the user is logged in
  bool _isLoggedIn = false;

  void _login() {
    setState(() {
      _isLoggedIn = true;
    });
  }

  void _logout() {
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kPrimaryColor,
        primarySwatch: Colors.deepPurple,
      ),
      // Use a ternary operator to switch between LoginScreen and MainAppView
      home: _isLoggedIn 
          ? MainAppView(logoutCallback: _logout) 
          : LoginScreen(loginCallback: _login),
    );
  }
}

// --- Main App View with Bottom Navigation ---
class MainAppView extends StatefulWidget {
  final VoidCallback logoutCallback;

  const MainAppView({super.key, required this.logoutCallback});

  @override
  State<MainAppView> createState() => _MainAppViewState();
}

class _MainAppViewState extends State<MainAppView> {
  int _selectedIndex = 0;

  late final List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    // Initialize the list of screens
    _widgetOptions = <Widget>[
      const DashboardScreen(),
      const TaskListScreen(),
      // Pass the logout callback to the Account screen
      AccountScreen(logoutCallback: widget.logoutCallback), 
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The current screen is displayed here
      body: _widgetOptions.elementAt(_selectedIndex), 
      // The bottom navigation bar for switching screens
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: 'Task',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}