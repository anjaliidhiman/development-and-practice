import 'dart:math';

import 'package:dio_with_bloc/Practice/bloc/post_bloc/post_event.dart';
import 'package:dio_with_bloc/Practice/bloc/post_bloc/post_state.dart';
import 'package:dio_with_bloc/Practice/model/post_model.dart';
import 'package:dio_with_bloc/practice/bloc/post_bloc/post_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostScreen extends StatelessWidget {
  PostScreen({super.key});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final postBloc = BlocProvider.of<PostBloc>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: BlocConsumer<PostBloc, PostState>(
          bloc: postBloc,
          builder: (context, state) {
            if (state is PostLoadingState) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is PostFailedState) {
              return Center(child: Text(state.err.toString()));
            }

            if (state is PostAddedSuccessState) {
              return Center(child: Text(state.successMsg.toString()));
            }

            return Column(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 20,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: titleController,
                          decoration: InputDecoration(hintText: 'Enter Title'),
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: bodyController,
                          decoration: InputDecoration(hintText: 'Enter Body'),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: () {
                    postBloc.add(
                      PostAddEvent(
                        postModel: PostModel(
                          userId: Random().nextInt(100) + 1,
                          title: titleController.text,
                          body: bodyController.text,
                        ),
                      ),
                    );
                  },
                  child: Text('Add Post'),
                ),
              ],
            );
          },
          listener: (context, state) {},
        ),
      ),
    );
  }
}
