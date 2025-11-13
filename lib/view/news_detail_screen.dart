import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      home: const NewsListScreen(),
    );
  }
}

// Dummy news data
final List<Map<String, dynamic>> articles = [
  {
    'title': 'Flutter 3.13 Released',
    'description': 'New features and improvements in Flutter 3.13.',
    'content': 'Detailed content of Flutter 3.13 release.',
    'url': 'https://flutter.dev',
  },
  {
    'title': 'Dart 3.3 Released',
    'description': 'Dart 3.3 introduces new language features.',
    'content': 'Details about Dart 3.3 improvements.',
    'url': 'https://dart.dev',
  },
];

class NewsListScreen extends StatelessWidget {
  const NewsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News List')),
      body: ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return ListTile(
            title: Text(article['title'] ?? ''),
            subtitle: Text(article['description'] ?? ''),
            onTap: () {
              // Navigate to details
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NewsDetailScreen(article: article),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class NewsDetailScreen extends StatelessWidget {
  final Map<String, dynamic> article;

  const NewsDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Article Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article['title'] ?? '',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(article['description'] ?? ''),
            const SizedBox(height: 10),
            Text(article['content'] ?? ''),
          ],
        ),
      ),
    );
  }
}
