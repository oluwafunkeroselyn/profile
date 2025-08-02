import 'package:flutter/material.dart';

// Dummy MainApp widget for navigation target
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


class AppColors {
  static const Color text = Colors.black87;
  static const Color icon = Colors.green;
}

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  final List<Book> favoriteBooks = const [
    Book(title: '1984', author: 'George Orwell', year: 1949),
    Book(title: 'To Kill a Mockingbird', author: 'Harper Lee', year: 1960),
    Book(title: 'The Great Gatsby', author: 'F. Scott Fitzgerald', year: 1925),
  ];

  final List<Book> oldFavorites = const [
    Book(title: 'Moby Dick', author: 'Herman Melville', year: 1851),
    Book(title: 'Pride and Prejudice', author: 'Jane Austen', year: 1813),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 230, 253, 236),
      appBar: AppBar(
        title: const Text('Favorite Books'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const MainApp()),
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'New Favorites',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 12),
            ...favoriteBooks.map((book) => BookTile(
              title: book.title,
              subtitle: 'by ${book.author} (${book.year})',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected "${book.title}"')),
                );
              },
            )),
            const Divider(height: 40),
            const Text(
              'Old Favorites',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 12),
            ...oldFavorites.map((book) => BookTile(
              title: book.title,
              subtitle: 'by ${book.author} (${book.year})',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected "${book.title}"')),
                );
              },
            )),
          ],
        ),
      ),
    );
  }
}

class Book {
  final String title;
  final String author;
  final int year;

  const Book({
    required this.title,
    required this.author,
    required this.year,
  });
}

class BookTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const BookTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.book, color: AppColors.icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
    );
  }
}

