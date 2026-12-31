import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_bloc.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_event.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userIDController = TextEditingController();
    final titleController = TextEditingController();
    final bodyController = TextEditingController();
    final postBloc = BlocProvider.of<PostBloc>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Create Post')),
      body: BlocListener<PostBloc, PostState>(
        listener: (context, state) {
          if (state is PostAddedSuccessState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.successMsg)));
            Navigator.pop(context);
          } else if (state is PostErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: userIDController,
                decoration: const InputDecoration(labelText: 'User ID'),
              ),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: bodyController,
                decoration: const InputDecoration(labelText: 'Body'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final post = PostEntity(
                    userId: int.parse(userIDController.text),
                    title: titleController.text,
                    body: bodyController.text,
                  );
                  postBloc.add(CreatePostEvent(post));

                  Future.delayed(Duration(seconds: 1), () {
                    context.pop();
                  });
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
