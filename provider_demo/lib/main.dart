import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Model: Item trong giỏ hàng
class Item {
  final String name;
  final double price;
  Item(this.name, this.price);
}

// State: Giỏ hàng
class CartModel with ChangeNotifier {
  final List<Item> _items = [];
  List<Item> get items => _items;

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.price);

  void add(Item item) {
    _items.add(item);
    notifyListeners(); // thông báo cho UI rebuild
  }

  void remove(Item item) {
    _items.remove(item);
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Provider Giỏ Hàng',
      home: ShopPage(),
    );
  }
}

class ShopPage extends StatelessWidget {
  ShopPage({Key? key}) : super(key: key);

  final List<Item> shopItems = [
    Item('Táo', 2.5),
    Item('Cam', 3.0),
    Item('Chuối', 1.5),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>(); // lắng nghe giỏ hàng

    return Scaffold(
      appBar: AppBar(
        title: Text('Giỏ Hàng (${cart.items.length})'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: shopItems.length,
              itemBuilder: (context, index) {
                final item = shopItems[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('\$${item.price}'),
                  trailing: ElevatedButton(
                    onPressed: () {
                      context.read<CartModel>().add(item);
                    },
                    child: const Text('Thêm'),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Tổng tiền: \$${cart.totalPrice}',
              style: const TextStyle(fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}
