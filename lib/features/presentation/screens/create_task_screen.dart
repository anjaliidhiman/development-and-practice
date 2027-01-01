import 'package:clean_architecture/features/presentation/bloc/task_bloc.dart';
import 'package:clean_architecture/features/presentation/bloc/task_events.dart';
import 'package:clean_architecture/features/presentation/bloc/task_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final taskBloc = context.read<TaskBloc>();
    return Scaffold(
      appBar: AppBar(title: const Text('Create Task')),
      body: BlocConsumer<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoadingState) {
            return CircularProgressIndicator();
          }

          if (state is TaskErrorState) {
            return Center(child: Text(state.message));
          }
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Task Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Task Description',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      taskBloc.add(
                        TaskCreateEvent(
                          title: titleController.text,
                          description: descriptionController.text,
                        ),
                      );

                      titleController.clear();
                      descriptionController.clear();
                    },
                    child: const Text('Create Task'),
                  ),
                ),
              ],
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
