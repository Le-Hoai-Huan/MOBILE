// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'shop_page.dart';

// Model sản phẩm
class Item {
  final String name;
  final double price;
  Item(this.name, this.price);

  @override
  bool operator ==(Object other) =>
      other is Item && name == other.name && price == other.price;
  @override
  int get hashCode => name.hashCode ^ price.hashCode;
}

// Provider: Quản lý giỏ hàng toàn cục
class CartModel with ChangeNotifier {
  final List<Item> _items = [];

  List<Item> get items => List.unmodifiable(_items);
  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.price);

  void add(Item item) {
    _items.add(item);
    notifyListeners(); // Thông báo UI cập nhật
  }

  void remove(Item item) {
    _items.remove(item);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

// Khởi tạo Provider
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartModel(), // Tạo giỏ hàng
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Provider Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: ShopPage(),
    );
  }
}
