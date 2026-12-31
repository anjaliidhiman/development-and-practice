import 'dart:developer';

import 'package:dio_with_bloc/Practice/clean_archi/core/usecases/usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/usecases/create_post_usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/usecases/get_post_usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_event.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/bloc/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final CreatePostUsecase createPostUsecase;
  final GetPostUsecase getPostsUseCase;

  PostBloc({required this.createPostUsecase, required this.getPostsUseCase})
    : super(PostInitialState()) {
    List<PostEntity> posts = [];

    on<FetchPostsEvent>((event, emit) async {
      emit(PostLoadingState());

      try {
        final result = await getPostsUseCase.call(NoParams());
        posts = result;

        log('Fetched posts: ${posts.length}');
        log('Fetched posts: ${result.toString()}');
        emit(PostLoadedState(result));
      } catch (e) {
        emit(PostErrorState(e.toString()));
      }
    });

    on<CreatePostEvent>((event, emit) async {
      emit(PostLoadingState());

      try {
        final newPost = await createPostUsecase.call(event.post);
        posts = [newPost, ...posts];
        log('Post created successfully');

        emit(PostCreatedState(newPost));
        emit(PostLoadedState(posts));
      } catch (e) {
        emit(PostErrorState(e.toString()));
      }
    });
  }
}
