import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/products_provider.dart';
import '../widgets/product_card.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryTitle;
  const CategoryProductsScreen({required this.categoryTitle, super.key});

  @override
  Widget build(BuildContext context) {
    final products = Provider.of<ProductsProvider>(context).findByCategory(categoryTitle);

    return Scaffold(
      appBar: AppBar(title: Text(categoryTitle.toUpperCase())),
      body: products.isEmpty 
        ? const Center(child: Text('No products in this category.'))
        : GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 16, mainAxisSpacing: 16,
            ),
            itemBuilder: (ctx, i) => ProductCard(product: products[i]),
          ),
    );
  }
}