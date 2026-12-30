import 'package:dio_with_bloc/task_management/feature/task/model/task_model.dart';

abstract class TaskEvent {}

class LoadTaskEvent extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final TaskModel task;
  AddTaskEvent({required this.task});
}

class DeleteTaskEvent extends TaskEvent {
  final int id;
  DeleteTaskEvent({required this.id});
}
