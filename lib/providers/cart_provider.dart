
import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String title;
  final int quantity;
  final double price;

  CartItem({required this.id, required this.title, required this.quantity, required this.price});
}

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};
  int get itemCount => _items.length;

  double get totalAmount { // حساب الإجمالي المطلوب في التمرين
    var total = 0.0;
    _items.forEach((key, cartItem) => total += cartItem.price * cartItem.quantity);
    return total;
  }

  void addItem(String productId, double price, String title) {
    if (_items.containsKey(productId)) {
      _items.update(productId, (ex) => CartItem(id: ex.id, title: ex.title, price: ex.price, quantity: ex.quantity + 1));
    } else {
      _items.putIfAbsent(productId, () => CartItem(id: productId, title: title, price: price, quantity: 1));
    }
    notifyListeners(); // تنبيه الواجهة لإعادة البناء
  }

  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;
    if (_items[productId]!.quantity > 1) {
      _items.update(productId, (ex) => CartItem(id: ex.id, title: ex.title, price: ex.price, quantity: ex.quantity - 1));
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }
}