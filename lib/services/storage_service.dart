import 'package:hive_flutter/hive_flutter.dart';
import '../models/item_model.dart';

class StorageService {
  static const String boxName = 'tasks_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskItemAdapter());
    await Hive.openBox<TaskItem>(boxName);
  }

  static Box<TaskItem> getBox() {
    return Hive.box<TaskItem>(boxName);
  }

  static List<TaskItem> getTasks() {
    return getBox().values.toList();
  }

  static Future<void> addTask(TaskItem task) async {
    await getBox().add(task);
  }

  static Future<void> deleteTask(int index) async {
    await getBox().deleteAt(index);
  }

  static Future<void> toggleTask(int index) async {
    final task = getBox().getAt(index);
    if (task != null) {
      task.isDone = !task.isDone;
      await task.save();
    }
  }
}