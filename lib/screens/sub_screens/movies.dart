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


class AppColors {
  static const Color text = Colors.black87;
  static const Color icon = Colors.green;
}

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  final List<Movie> newMovies = const [
    Movie(title: 'Spider-Man: No Way Home', year: 2021),
    Movie(title: 'Dune', year: 2021),
    Movie(title: 'No Time to Die', year: 2021),
  ];

  final List<Movie> oldMovies = const [
    Movie(title: 'The Godfather', year: 1972),
    Movie(title: 'Pulp Fiction', year: 1994),
    Movie(title: 'Forrest Gump', year: 1994),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 230, 253, 236),
      appBar: AppBar(
        title: const Text('Movies'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainApp()),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'New Movies',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 12),
            ...newMovies.map(
              (movie) => MovieTile(
                title: movie.title,
                subtitle: 'Released: ${movie.year}',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Selected "${movie.title}"')),
                  );
                },
              ),
            ),
            const Divider(height: 40),
            const Text(
              'Old Movies',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 12),
            ...oldMovies.map(
              (movie) => MovieTile(
                title: movie.title,
                subtitle: 'Released: ${movie.year}',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Selected "${movie.title}"')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Movie {
  final String title;
  final int year;

  const Movie({
    required this.title,
    required this.year,
  });
}

class MovieTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const MovieTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.movie, color: AppColors.icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
    );
  }
}
