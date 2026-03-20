import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/storage_service.dart';

class LocalDataScreen extends StatefulWidget {
  const LocalDataScreen({super.key});

  @override
  State<LocalDataScreen> createState() => _LocalDataScreenState();
}

class _LocalDataScreenState extends State<LocalDataScreen> {
  final TextEditingController _controller = TextEditingController();
  List<TaskItem> _items = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  void _loadTasks() {
    setState(() {
      _items = StorageService.getTasks();
    });
  }

  Future<void> _addItem() async {
    if (_controller.text.trim().isEmpty) return;

    final task = TaskItem(title: _controller.text.trim());

    await StorageService.addTask(task);
    _controller.clear();
    _loadTasks();
  }

  Future<void> _deleteItem(int index) async {
    await StorageService.deleteTask(index);
    _loadTasks();
  }

  Future<void> _toggleItem(int index) async {
    await StorageService.toggleTask(index);
    _loadTasks();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hive Local Storage'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Введите задачу',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _addItem,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: _items.isEmpty
                ? const Center(
              child: Text('Нет данных'),
            )
                : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];

                return ListTile(
                  leading: Checkbox(
                    value: item.isDone,
                    onChanged: (_) => _toggleItem(index),
                  ),
                  title: Text(
                    item.title,
                    style: TextStyle(
                      decoration: item.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () => _deleteItem(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}