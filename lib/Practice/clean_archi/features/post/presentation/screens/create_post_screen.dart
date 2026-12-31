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
    final formKey = GlobalKey<FormState>();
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
          child: Form(
            key: formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: userIDController,
                  decoration: const InputDecoration(labelText: 'User ID'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a User ID';
                    }

                    if (value != null && int.tryParse(value) == null) {
                      return 'Please enter a valid number';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a Title';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: bodyController,
                  decoration: const InputDecoration(labelText: 'Body'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a Body';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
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
      ),
    );
  }
}
