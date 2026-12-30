import 'dart:convert';

import 'package:dio_with_bloc/task_management/feature/task/bloc/task_event.dart';
import 'package:dio_with_bloc/task_management/feature/task/bloc/task_state.dart';
import 'package:dio_with_bloc/task_management/feature/task/model/task_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce/hive.dart';



class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final List<TaskModel> taskList = [];

  TaskBloc() : super(InitialTaskState()) {
    on<LoadTaskEvent>((event, emit) {
      emit(LoadingTaskState());
      taskList.clear();
      final taskBox = Hive.box('taskBox');
      for (var data in taskBox.values) {
        final jsonData = jsonDecode(data);

        final task = TaskModel.fromJson(jsonData);

        taskList.add(task);
      }

      emit(LoadedTaskState(tasksList: [...taskList]));
    });

    on<AddTaskEvent>((event, emit) async {
      final taskBox = Hive.box('taskBox');

      final jsonData = jsonEncode(event.task.toJson());
      await taskBox.put(event.task.id.toString(), jsonData);

      taskList.add(event.task);
      emit(LoadedTaskState(tasksList: [...taskList]));
    });

    on<DeleteTaskEvent>((event, emit) async {
      final taskBox = Hive.box('taskBox');

      await taskBox.delete(event.id.toString());

      taskList.removeWhere((task) => event.id == task.id);
      emit(LoadedTaskState(tasksList: [...taskList]));
    });
  }
}
