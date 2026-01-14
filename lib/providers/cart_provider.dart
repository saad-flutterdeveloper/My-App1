import 'package:flutter/material.dart';
import '../cart_item.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _cartItems = [];
  final Set<String> _favorites = {};

  List<CartItem> get cartItems => _cartItems;

  List<CartItem> get favoriteItems =>
      _cartItems.where((item) => _favorites.contains(item.id)).toList();

  void addToCart(CartItem item) {
    if (!_cartItems.any((i) => i.id == item.id)) {
      _cartItems.add(item);
      notifyListeners();
    }
  }

  void removeFromCart(String id) {
    _cartItems.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  double get totalAmount {
    return _cartItems.fold(0.0, (sum, item) => sum + item.price);
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.contains(id);
}
