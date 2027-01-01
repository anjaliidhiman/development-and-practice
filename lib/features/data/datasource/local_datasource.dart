import 'dart:developer';

import 'package:clean_architecture/features/data/models/task_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

abstract class TaskLocalDatasource {
  Future<void> createTask(TaskModel task);
  Future<List<TaskModel>> loadTasks();
}

class TaskLocalDatasourceImpl implements TaskLocalDatasource {
  final Box taskBox;
  TaskLocalDatasourceImpl(this.taskBox);

  @override
  Future<void> createTask(TaskModel task) async {
    await taskBox.put(task.id, task.toJson());
    log('Task created: ${task.toJson()}');

    log('Task box length: ${taskBox.length}');
  }

  @override
  Future<List<TaskModel>> loadTasks() async {
    final tasks = taskBox.values
        .whereType<Map>()
        .map((taskJson) => TaskModel.fromJson(taskJson))
        .toList();
    log('Loaded tasks: $tasks');
    return tasks;
    // return taskBox.values.toMap();
    // return List<TaskModel>;
  }
}
