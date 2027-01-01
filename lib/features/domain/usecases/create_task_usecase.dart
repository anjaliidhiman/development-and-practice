import 'package:clean_architecture/core/usecase/task_usecase.dart';
import 'package:clean_architecture/features/domain/entity/task_entity.dart';
import 'package:clean_architecture/features/domain/repo/task_repo.dart';

class CreateTaskUsecase extends TaskUseCase<void, TaskEntity> {
  final TaskRepo taskRepo;
  CreateTaskUsecase(this.taskRepo);

  @override
  Future<void> call(task) async {
    await taskRepo.createTask(task);
  }
}
