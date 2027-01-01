import 'package:clean_architecture/features/data/datasource/local_datasource.dart';
import 'package:clean_architecture/features/data/models/task_model.dart';
import 'package:clean_architecture/features/domain/entity/task_entity.dart';
import 'package:clean_architecture/features/domain/repo/task_repo.dart';

class TaskRepoImp implements TaskRepo {
  final TaskLocalDatasource taskLocalDatasource;

  TaskRepoImp(this.taskLocalDatasource);

  @override
  Future<void> createTask(TaskEntity task) async {
    TaskModel taskModel = TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
    );

    await taskLocalDatasource.createTask(taskModel);
  }

  @override
  Future<List<TaskEntity>> loadTask() {
    return taskLocalDatasource.loadTasks();
  }
}
