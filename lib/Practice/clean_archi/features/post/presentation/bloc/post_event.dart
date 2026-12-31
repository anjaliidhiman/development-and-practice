import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';

abstract class PostEvent {}

class FetchPostsEvent extends PostEvent {}

class CreatePostEvent extends PostEvent {
  final PostEntity post;
  CreatePostEvent(this.post);
}
