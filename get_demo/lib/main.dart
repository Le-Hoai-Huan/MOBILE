// main.dart - GetX Todo Demo (Phiên bản sạch & đơn giản)

import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Controller duy nhất - quản lý toàn bộ trạng thái
class TodoController extends GetxController {
  var todos = <String>[].obs;

  void add(String text) {
    if (text.trim().isNotEmpty) {
      todos.add(text.trim());
    }
  }

  void remove(int index) => todos.removeAt(index);
  void clear() => todos.clear();
}

void main() {
  // Đăng ký controller một lần duy nhất
  Get.put(TodoController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Todo Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// Trang chính - chỉ có nút mở Todo
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetX Demo'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FilledButton.icon(
          onPressed: () => Get.to(() => const TodoPage()),
          icon: const Icon(Icons.checklist),
          label: const Text(
            'Mở Danh Sách Việc Làm',
            style: TextStyle(fontSize: 18),
          ),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
        ),
      ),
    );
  }
}

// Trang Todo - chính là nơi làm việc
class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TodoController>();
    final inputCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách việc cần làm'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          Obx(
            () => controller.todos.isEmpty
                ? const SizedBox()
                : IconButton(
                    icon: const Icon(Icons.delete_sweep),
                    onPressed: () {
                      controller.clear();
                      Get.snackbar(
                        'Đã xoá',
                        'Xoá toàn bộ công việc',
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                    },
                  ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Ô nhập liệu
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: inputCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Thêm việc cần làm...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (value) {
                      controller.add(value);
                      inputCtrl.clear();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton(
                  mini: true,
                  onPressed: () {
                    controller.add(inputCtrl.text);
                    inputCtrl.clear();
                  },
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // Danh sách todo
          Expanded(
            child: Obx(() {
              if (controller.todos.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.task_alt, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'Chưa có công việc nào',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      Text('Thêm một việc để bắt đầu nhé!'),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.todos.length,
                itemBuilder: (context, index) {
                  final todo = controller.todos[index];
                  return Dismissible(
                    key: Key(todo + index.toString()),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) {
                      controller.remove(index);
                      Get.snackbar(
                        'Đã xoá',
                        '"$todo"',
                        backgroundColor: Colors.red[400],
                        colorText: Colors.white,
                      );
                    },
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text(todo),
                        trailing: const Icon(
                          Icons.drag_handle,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
