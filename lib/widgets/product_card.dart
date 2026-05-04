// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/product.dart';
// import '../providers/products_provider.dart';
// import '../providers/cart_provider.dart';

// class ProductCard extends StatelessWidget {
//   final Product product;
//   const ProductCard({required this.product, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF1A1A1A),
//         borderRadius: BorderRadius.circular(24),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Stack(
//               children: [
//                 ClipRRect(
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
//                   child: Image.network(product.imageUrl, fit: BoxFit.cover, width: double.infinity),
//                 ),
//                 Positioned(
//                   top: 8, right: 8,
//                   child: CircleAvatar(
//                     backgroundColor: Colors.black38,
//                     child: IconButton(
//                       icon: Icon(product.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.redAccent, size: 20),
//                       onPressed: () => context.read<ProductsProvider>().toggleFavoriteStatus(product.id),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1),
//                 const SizedBox(height: 4),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text('\$${product.price}', style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold)),
//                     InkWell(
//                       onTap: () {
//                         context.read<CartProvider>().addItem(product.id, product.price, product.title);
//                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart!'), duration: Duration(seconds: 1)));
//                       },
//                       child: const Icon(Icons.add_circle, color: Colors.cyanAccent, size: 28),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/products_provider.dart';
import '../providers/cart_provider.dart';
import '../screens/product_detail_screen.dart'; // جديد

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // أضفنا هذا للانتقال للتفاصيل
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => ProductDetailScreen(productId: product.id),
        ));
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                    child: Hero( // Hero animation
                      tag: product.id,
                      child: Image.network(product.imageUrl, fit: BoxFit.cover, width: double.infinity),
                    ),
                  ),
                  Positioned(
                    top: 8, right: 8,
                    child: CircleAvatar(
                      backgroundColor: Colors.black38,
                      child: IconButton(
                        icon: Icon(product.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.redAccent, size: 20),
                        onPressed: () => context.read<ProductsProvider>().toggleFavoriteStatus(product.id),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('\$${product.price}', style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold)),
                      InkWell(
                        onTap: () {
                          context.read<CartProvider>().addItem(product.id, product.price, product.title);
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart!'), duration: Duration(seconds: 1)));
                        },
                        child: const Icon(Icons.add_circle, color: Colors.cyanAccent, size: 28),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}