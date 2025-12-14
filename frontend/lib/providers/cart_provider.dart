import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:frontend/models/food_model.dart';
import "package:frontend/models/cart_model.dart";


class CartProvider extends ChangeNotifier {
  static const _cartKey = 'cart_items';

  final List<Cart> _items = [];

  List<Cart> get items => _items;

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  bool get isEmpty => _items.isEmpty;

  // ================= LOAD =================
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_cartKey);

    if (jsonString == null) return;

    final List list = jsonDecode(jsonString);
    _items
      ..clear()
      ..addAll(list.map((e) => Cart.fromJson(e)));

    notifyListeners();
  }

  // ================= SAVE =================
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _cartKey,
      jsonEncode(_items.map((e) => e.toJson()).toList()),
    );
  }

  // ================= ACTIONS =================
  bool addFood(Food food, int quantity) {
    
    try {
      final index = _items.indexWhere(
        (e) => e.food.name == food.name,
      );

      if (index >= 0) {
        _items[index].quantity += quantity;
      } else {
        _items.add(Cart(food: food, quantity: quantity));
      }

      _saveCart();
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  void removeFood(int foodId) {
    _items.removeWhere((e) => e.food.id == foodId);
    _saveCart();
    notifyListeners();
  }

  void decrease(int foodId) {
    final index = _items.indexWhere((e) => e.food.id == foodId);
    if (index < 0) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }

    _saveCart();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }
}
