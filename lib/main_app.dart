import 'package:flutter/material.dart';
import 'package:profile/screens/sub_screens/home_screen.dart';
import 'package:profile/screens/sub_screens/profile.dart';
import 'package:profile/screens/sub_screens/movies.dart';
import 'package:profile/screens/sub_screens/favorite.dart';

class MainApp extends StatefulWidget {
  final String name;
  final String userId;
  final String username;
  final String email;
  final String phoneNumber;

  const MainApp({
    super.key,
    required this.name,
    required this.userId,
    required this.username,
    required this.email,
    required this.phoneNumber,
  });

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    _screens = [
      HomeScreen(userIdentifier: widget.userId),
      const MovieScreen(),
      const FavoriteScreen(),
      ProfileScreen(
        name: widget.name,
        email: widget.email,
        username: widget.username,
        phoneNumber: widget.phoneNumber,
      ),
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
      appBar: AppBar(
        title: const Text('Main App'),
        backgroundColor: Colors.green,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
