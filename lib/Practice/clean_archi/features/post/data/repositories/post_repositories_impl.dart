import 'package:dio_with_bloc/Practice/clean_archi/features/post/data/datasource/post_remote_datasource.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/data/models/post_model.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/entities/post_entity.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDatasource _postRemoteDatasource;
  PostRepositoryImpl(this._postRemoteDatasource);

  @override
  Future<PostEntity> createPost(PostEntity post) {
    return _postRemoteDatasource.createPost(PostModel.fromEntity(post));
  }

  @override
  Future<List<PostEntity>> getPosts() {
    return _postRemoteDatasource.getPosts();
  }
}
