import 'package:dio_with_bloc/Practice/clean_archi/core/usecases/usecase.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/repositories/post_repository.dart';

class GetPostUsecase implements UserCase<List<PostEntity>, NoParams> {
  final PostRepository postRepository;

  GetPostUsecase(this.postRepository);

  @override
  Future<List<PostEntity>> call(NoParams params) {
    return postRepository.getPosts();
  }
}
