
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductsProvider with ChangeNotifier {
  final List<Product> _items = [
    // --- فئة الإلكترونيات (Electronics) ---
    Product(
      id: 'p1',
      category: 'Electronics',
      title: 'Aura Headphones',
      description: 'سماعات محيطية بخاصية إلغاء الضوضاء وعمر بطارية طويل.',
      price: 149.99,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
    ),
    Product(
      id: 'p2',
      category: 'Electronics',
      title: 'Nova Smart Watch',
      description: 'ساعة ذكية لمراقبة الصحة والأنشطة الرياضية مع شاشة AMOLED.',
      price: 129.90,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
    ),
    Product(
      id: 'p5',
      category: 'Electronics',
      title: 'Pro Laptop M2',
      description: 'لابتوب قوي للأعمال والمونتاج مع معالج M2 وشاشة ريتينا.',
      price: 1299.00,
      imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500',
    ),

    // --- فئة الأزياء (Fashion) ---
    Product(
      id: 'p4',
      category: 'Fashion',
      title: 'Luro Leather Bag',
      description: 'حقيبة يد مصنوعة من الجلد الطبيعي بتصميم عصري وأنيق.',
      price: 59.99,
      imageUrl: 'https://images.unsplash.com/photo-1584917033904-4934adbe471f?w=500',
    ),
    Product(
      id: 'p6',
      category: 'Fashion',
      title: 'Classic Sneakers',
      description: 'حذاء رياضي مريح جداً مناسب للمشي والملابس الكاجوال.',
      price: 85.00,
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
    ),
    Product(
      id: 'p7',
      category: 'Fashion',
      title: 'Denim Jacket',
      description: 'جاكيت جينز كلاسيكي عالي الجودة يدوم طويلاً.',
      price: 45.50,
      imageUrl: 'https://images.unsplash.com/photo-1523205771623-e0faa4d2813d?w=500',
    ),

    // --- فئة الرياضة (Sports) ---
    Product(
      id: 'p8',
      category: 'Sports',
      title: 'Pro Basketball',
      description: 'كرة سلة احترافية مصممة للثبات والتحكم العالي في الملاعب.',
      price: 29.99,
      imageUrl: 'https://images.unsplash.com/photo-1519861531473-9200262188bf?w=500',
    ),
    Product(
      id: 'p9',
      category: 'Sports',
      title: 'Yoga Mat Pro',
      description: 'سجادة يوغا غير قابلة للانزلاق توفر الراحة أثناء التمرين.',
      price: 19.50,
      imageUrl: 'https://images.unsplash.com/photo-1592432676554-0b44b826500c?w=500',
    ),
    Product(
      id: 'p10',
      category: 'Sports',
      title: 'Dumbbells 5kg',
      description: 'زوج من الدمبل بوزن 5 كجم مناسب للتمارين المنزلية.',
      price: 34.00,
      imageUrl: 'https://images.unsplash.com/photo-1586401100295-7a8096fd231a?w=500',
    ),

    // --- فئة العطور (Perfumes) ---
    Product(
      id: 'p3',
      category: 'Perfumes',
      title: 'Signature Perfume',
      description: 'عطر فاخر يجمع بين روائح الأخشاب والزهور النادرة.',
      price: 74.99,
      imageUrl: 'https://images.unsplash.com/photo-1541643600914-78b084683601?w=500',
    ),
    Product(
      id: 'p11',
      category: 'Perfumes',
      title: 'Ocean Breeze',
      description: 'عطر منعش برائحة البحر والليمون، مثالي لفصل الصيف.',
      price: 55.00,
      imageUrl: 'https://images.unsplash.com/photo-1523293182086-7651a899d37f?w=500',
    ),
    Product(
      id: 'p12',
      category: 'Perfumes',
      title: 'Oud Royal',
      description: 'عطر عود أصيل وفخم للمناسبات الرسمية والخاصة.',
      price: 120.00,
      imageUrl: 'https://images.unsplash.com/photo-1547887538-e3a2f32cb1cc?w=500',
    ),
  ];

  List<Product> get items => [..._items];
  List<Product> get favoriteItems => _items.where((prod) => prod.isFavorite).toList();

  Product findById(String id) => _items.firstWhere((prod) => prod.id == id);

  List<Product> findByCategory(String categoryName) {
    return _items.where((prod) => prod.category == categoryName).toList();
  }

  void toggleFavoriteStatus(String id) {
    final prod = _items.firstWhere((p) => p.id == id);
    prod.isFavorite = !prod.isFavorite;
    notifyListeners();
  }
}