import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/products_provider.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;
  const ProductDetailScreen({required this.productId, super.key});

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<ProductsProvider>(context, listen: false).findById(productId);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: product.id,
                child: Image.network(product.imageUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(product.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                        Text('\$${product.price}', style: const TextStyle(fontSize: 24, color: Colors.cyanAccent, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Chip(label: Text(product.category), backgroundColor: Colors.white10),
                    const SizedBox(height: 20),
                    const Text('Description', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text(product.description, style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.5)),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: ElevatedButton.icon(
        onPressed: () {
          context.read<CartProvider>().addItem(product.id, product.price, product.title);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart!')));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.cyanAccent, foregroundColor: Colors.black,
          minimumSize: Size(MediaQuery.of(context).size.width * 0.9, 60),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        icon: const Icon(Icons.shopping_bag),
        label: const Text('ADD TO CART', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
    );
  }
}