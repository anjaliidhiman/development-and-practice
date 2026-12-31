import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';

abstract class PostState {}

class PostInitialState extends PostState {}

class PostLoadingState extends PostState {}

class PostLoadedState extends PostState {
  final List<PostEntity> posts;

  PostLoadedState(this.posts);
}

class PostCreatedState extends PostState {
  final PostEntity post;
  PostCreatedState(this.post);
}


class PostErrorState extends PostState {
  final String message;

  PostErrorState(this.message);
}
class PostAddedSuccessState extends PostState {
  final String successMsg;

  PostAddedSuccessState(this.successMsg);
}
