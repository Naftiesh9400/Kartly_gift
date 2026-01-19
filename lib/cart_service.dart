import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String name;
  final int amount;
  final int quantity;
  final double total;

  CartItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.quantity,
  }) : total = (amount * quantity).toDouble();
}

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();

  factory CartService() {
    return _instance;
  }

  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void addItem(String name, int amount, int quantity) {
    _items.add(
      CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        amount: amount,
        quantity: quantity,
      ),
    );
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
