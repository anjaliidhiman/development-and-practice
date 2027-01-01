import 'package:clean_architecture/core/usecase/task_usecase.dart';
import 'package:clean_architecture/features/domain/entity/task_entity.dart';
import 'package:clean_architecture/features/domain/repo/task_repo.dart';

class LoadTasksUsecase extends TaskUseCase<List<TaskEntity>, void> {
  final TaskRepo taskRepo;

  LoadTasksUsecase(this.taskRepo);

  // @override
  // Future<List<TaskEntity>> call() {
  //   return taskRepo.loadTask();
  // }

  @override
  Future<List<TaskEntity>> call(void params) {
    return taskRepo.loadTask();
  }
}
