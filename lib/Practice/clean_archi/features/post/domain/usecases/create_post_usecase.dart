import 'package:dio_with_bloc/Practice/clean_archi/core/usecases/usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/repositories/post_repository.dart';

class CreatePostUsecase implements UserCase<PostEntity, PostEntity> {
  final PostRepository postRepository;

  CreatePostUsecase(this.postRepository);

  @override
  Future<PostEntity> call(PostEntity post) {
    return postRepository.createPost(post);
  }
}
