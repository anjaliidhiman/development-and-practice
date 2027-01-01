import 'package:clean_architecture/features/domain/entity/task_entity.dart';

abstract class TaskRepo {
  Future<void> createTask(TaskEntity task);
  Future<List<TaskEntity>> loadTask();
}
