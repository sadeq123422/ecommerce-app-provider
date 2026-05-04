

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/products_provider.dart';
// import '../providers/cart_provider.dart';
// import './cart_screen.dart';
// import './favorites_screen.dart';
// import '../widgets/product_card.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final products = context.watch<ProductsProvider>().items;
//     final cartCount = context.watch<CartProvider>().itemCount;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('EXPLORE', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
//         actions: [
//           IconButton(icon: const Icon(Icons.favorite_border), onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FavoritesScreen()))),
//           IconButton(
//             icon: Badge(label: Text('$cartCount'), child: const Icon(Icons.shopping_bag_outlined)),
//             onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen())),
//           ),
//         ],
//       ),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: products.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 16, mainAxisSpacing: 16,
//         ),
//         itemBuilder: (ctx, i) => ProductCard(product: products[i]),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/products_provider.dart';
import '../providers/cart_provider.dart';
import './cart_screen.dart';
import './favorites_screen.dart';
import './categories_screen.dart'; // جديد
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductsProvider>().items;
    final cartCount = context.watch<CartProvider>().itemCount;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.grid_view_rounded), 
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoriesScreen())),
        ),
        title: const Text('EXPLORE', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FavoritesScreen()))),
          IconButton(
            icon: Badge(label: Text('$cartCount'), child: const Icon(Icons.shopping_bag_outlined)),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen())),
          ),
        ],
      ),
      body: GridView.builder(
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


