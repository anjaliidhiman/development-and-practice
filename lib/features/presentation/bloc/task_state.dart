import 'package:clean_architecture/features/domain/entity/task_entity.dart';

abstract class TaskState {}

class TaskInitialState extends TaskState {}

class TaskLoadingState extends TaskState {}

class TaskSucessState extends TaskState {
  final List<TaskEntity> tasks;

  TaskSucessState({this.tasks = const []});
}

class TaskErrorState extends TaskState {
  final String message;

  TaskErrorState({required this.message});
}
