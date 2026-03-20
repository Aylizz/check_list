import 'package:hive/hive.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0)
class TaskItem extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool isDone;

  TaskItem({
    required this.title,
    this.isDone = false,
  });
}