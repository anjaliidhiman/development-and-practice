import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:clean_architecture/features/domain/entity/task_entity.dart';
import 'package:clean_architecture/features/domain/usecases/create_task_usecase.dart';
import 'package:clean_architecture/features/domain/usecases/load_tasks_usecase.dart';
import 'package:clean_architecture/features/presentation/bloc/task_events.dart';
import 'package:clean_architecture/features/presentation/bloc/task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final CreateTaskUsecase createTaskUsecase;
  final LoadTasksUsecase loadTasksUsecase;

  TaskBloc(this.createTaskUsecase, this.loadTasksUsecase)
    : super(TaskInitialState()) {
    final List<TaskEntity> tasks = [];
    on<TaskCreateEvent>((event, emit) async {
      try {
        emit(TaskLoadingState());

        TaskEntity task = TaskEntity(
          id: (10000 + Random().nextInt(90000)).toString(),
          title: event.title,
          description: event.description,
        );

        await createTaskUsecase(task);
        tasks.add(task);

        emit(TaskSucessState(tasks: List.unmodifiable(tasks)));
      } catch (e) {
        emit(TaskErrorState(message: e.toString()));
      }
    });

    on<TaskLoadedEvent>((event, emit) async {
      try {
        emit(TaskLoadingState());
        final loadedTasks = await loadTasksUsecase(null);
        tasks
          ..clear()
          ..addAll(loadedTasks);

        emit(TaskSucessState(tasks: List.unmodifiable(tasks)));
      } catch (e) {
        emit(TaskErrorState(message: e.toString()));
      }
    });
  }
}
