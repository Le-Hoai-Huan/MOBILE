// shop_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'main.dart';

class ShopPage extends StatelessWidget {
  ShopPage({super.key});

  // Danh sách sản phẩm cố định → dùng static const để tối ưu + dùng được const constructor
  final List<Item> products = [
    Item('Táo', 2.5),
    Item('Cam', 3.0),
    Item('Chuối', 1.5),
    Item('Nho', 5.0),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context
        .watch<CartModel>(); // Tự rebuild khi giỏ hàng thay đổi notify

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Giỏ hàng (${cart.items.length})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // ==================== Danh sách sản phẩm ====================
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final item = products[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal.shade100,
                      child: Text(
                        item.name[0],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '\$${item.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.teal,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    trailing: ElevatedButton.icon(
                      onPressed: () {
                        context.read<CartModel>().add(
                          item,
                        ); // Chỉ gọi hàm, không cần rebuild widget này

                        // SnackBar hiện ở trên cùng (chạy được mọi Flutter version)
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Đã thêm "${item.name}" vào giỏ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              backgroundColor: Colors.teal.shade600,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              margin: const EdgeInsets.only(
                                left: 16,
                                right: 16,
                                top: 8,
                                bottom: 100,
                              ),
                              duration: const Duration(milliseconds: 1000),
                            ),
                          );
                      },
                      icon: const Icon(Icons.add_shopping_cart, size: 18),
                      label: const Text('Thêm'),
                      style: ElevatedButton.styleFrom(
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ==================== Thanh tổng tiền + Thanh toán ====================
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Tổng cộng',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '\$${cart.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: cart.items.isEmpty
                      ? null
                      : () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              title: const Text('Thanh toán thành công!'),
                              content: Text(
                                'Tổng tiền: \$${cart.totalPrice.toStringAsFixed(2)}',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    context.read<CartModel>().clear();
                                    Navigator.pop(context);
                                  },
                                  child: const Text(
                                    'OK',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                  icon: const Icon(Icons.payment),
                  label: const Text(
                    'Thanh toán',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
