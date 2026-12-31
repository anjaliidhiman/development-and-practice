import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';

abstract class PostRepository {
  Future<List<PostEntity>> getPosts();
  Future<PostEntity> createPost(PostEntity post);
}