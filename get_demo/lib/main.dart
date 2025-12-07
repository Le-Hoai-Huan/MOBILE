import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Controller quản lý state
class AppController extends GetxController {
  var count = 0.obs;            // Counter reactive
  var todos = <String>[].obs;   // Todo list reactive

  void increment() => count++;
  void addTodo(String todo) => todos.add(todo);
  void clearTodos() => todos.clear();
}

void main() {
  runApp(GetMaterialApp(home: HomeScreen()));
}

class HomeScreen extends StatelessWidget {
  final AppController controller = Get.put(AppController()); // inject controller

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text("Counter: ${controller.count}"))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: controller.increment,
              child: Text("Increment Counter"),
            ),
            ElevatedButton(
              onPressed: () => Get.to(TodoScreen()), // navigation không context
              child: Text("Go to Todo Screen"),
            ),
          ],
        ),
      ),
    );
  }
}

class TodoScreen extends StatelessWidget {
  final AppController controller = Get.find(); // lấy lại controller share state
  final TextEditingController todoInput = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todos")),
      body: Column(
        children: [
          TextField(controller: todoInput, decoration: InputDecoration(labelText: "New Todo")),
          ElevatedButton(
            onPressed: () {
              if (todoInput.text.isNotEmpty) {
                controller.addTodo(todoInput.text);
                Get.snackbar("Added", "Todo added successfully"); // snackbar không cần context
                todoInput.clear();
              }
            },
            child: Text("Add Todo"),
          ),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: controller.todos.length,
              itemBuilder: (_, i) => ListTile(title: Text(controller.todos[i])),
            )),
          ),
          ElevatedButton(
            onPressed: () {
              Get.defaultDialog(
                title: "Clear All?",
                middleText: "Do you want to remove all todos?",
                onConfirm: () {
                  controller.clearTodos();
                  Get.back();
                },
                onCancel: () {},
              );
            },
            child: Text("Clear Todos"),
          ),
        ],
      ),
    );
  }
}
