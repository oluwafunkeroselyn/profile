import 'package:flutter/material.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main App')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigate to HomeScreen with dummy identifier
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MainApp(),
              ),
            );
          },
          child: const Text('Go to Menu'),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final String userIdentifier; // e.g., email or username

  const HomeScreen({super.key, required this.userIdentifier});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 230, 253, 236),
      appBar: AppBar(
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // You can navigate to another screen here if needed
            Navigator.pop(context); // return to MainApp
          },
        ),
        title: const Text('Alpha Learn'),
        actions: [
          const Icon(Icons.search),
          const SizedBox(width: 10),
          const Icon(Icons.notifications),
          const SizedBox(width: 10),
          IconButton(
            onPressed: () {
              // Add settings logic here
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Text(
            "Welcome '${widget.userIdentifier}'",
            style: const TextStyle(
              fontSize: 30,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
