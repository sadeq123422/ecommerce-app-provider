import 'package:flutter/material.dart';
import './category_products_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'title': 'Electronics', 'icon': Icons.electrical_services, 'color': Colors.cyanAccent},
    {'title': 'Fashion', 'icon': Icons.checkroom, 'color': Colors.pinkAccent},
    {'title': 'Sports', 'icon': Icons.sports_basketball, 'color': Colors.orangeAccent},
    {'title': 'Perfumes', 'icon': Icons.opacity, 'color': Colors.purpleAccent},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CATEGORIES')),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15,
        ),
        itemBuilder: (ctx, i) => InkWell(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => CategoryProductsScreen(categoryTitle: categories[i]['title']),
            ));
          },
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(categories[i]['icon'], size: 50, color: categories[i]['color']),
                const SizedBox(height: 10),
                Text(categories[i]['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}