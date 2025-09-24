import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProvider with ChangeNotifier {
  List<String> _items = [];

  List<String> get items => _items;

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('cart_items') ?? [];
    _items = data;
    notifyListeners();
  }

  void addItem(String item) async {
    _items.add(item);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('cart_items', _items);
  }

  void removeItem(String item) async {
    _items.remove(item);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('cart_items', _items);
  }
}
