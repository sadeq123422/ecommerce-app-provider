// class Product {
//   final String id;
//   final String title;
//   final double price;
//   final String imageUrl;
//   bool isFavorite;

//   Product({
//     required this.id,
//     required this.title,
//     required this.price,
//     required this.imageUrl,
//     this.isFavorite = false,
//   });
// }


class Product {
  final String id;
  final String title;
  final String description; // جديد
  final double price;
  final String imageUrl;
  final String category;    // جديد
  bool isFavorite;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isFavorite = false,
  });
}
