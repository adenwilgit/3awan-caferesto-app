import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/menu_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  void addItem(MenuModel menu) {
    final index = _items.indexWhere((item) => item.menu.id == menu.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(menu: menu));
    }
    notifyListeners();
  }

  void removeItem(MenuModel menu) {
    final index = _items.indexWhere((item) => item.menu.id == menu.id);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeItemCompletely(MenuModel menu) {
    _items.removeWhere((item) => item.menu.id == menu.id);
    notifyListeners();
  }

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
