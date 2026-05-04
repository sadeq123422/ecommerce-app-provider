import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/products_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProducts = context.watch<ProductsProvider>().favoriteItems;
    return Scaffold(
      appBar: AppBar(title: const Text('Your Favorites')),
      body: ListView.builder(
        itemCount: favProducts.length,
        itemBuilder: (ctx, i) => ListTile(
          leading: Image.network(favProducts[i].imageUrl),
          title: Text(favProducts[i].title),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => context.read<ProductsProvider>().toggleFavoriteStatus(favProducts[i].id),
          ),
        ),
      ),
    );
  }
}