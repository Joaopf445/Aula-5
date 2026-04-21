import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercício 1 - GridView',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const GridViewScreen(),
    );
  }
}

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  static const List<Map<String, String>> _items = [
    {
      'url': 'https://picsum.photos/seed/chennai/400/300',
      'title': 'Chennai',
      'subtitle': 'Flower Market',
    },
    {
      'url': 'https://picsum.photos/seed/tanjore1/400/300',
      'title': 'Tanjore',
      'subtitle': 'Bronze Works',
    },
    {
      'url': 'https://picsum.photos/seed/tanjore2/400/300',
      'title': 'Tanjore',
      'subtitle': 'Market',
    },
    {
      'url': 'https://picsum.photos/seed/tanjore3/400/300',
      'title': 'Tanjore',
      'subtitle': 'Thanjavur Temple',
    },
    {
      'url': 'https://picsum.photos/seed/tanjore4/400/300',
      'title': 'Tanjore',
      'subtitle': 'Thanjavur Temple',
    },
    {
      'url': 'https://picsum.photos/seed/pondicherry/400/300',
      'title': 'Pondicherry',
      'subtitle': 'Salt Farm',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercício 1 - GridView'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  item['url']!,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: Colors.grey[300], child: const Icon(Icons.image_not_supported)),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item['title']!,
                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          item['subtitle']!,
                          style: const TextStyle(color: Colors.white70, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
