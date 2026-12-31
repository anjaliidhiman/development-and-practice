import 'dart:convert';
import 'dart:developer';

import 'package:dio_with_bloc/Practice/clean_archi/core/network/api_client.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/data/models/post_model.dart';

abstract class PostRemoteDatasource {
  Future<List<PostModel>> getPosts();
  Future<PostModel> createPost(PostModel post);
}

class PostRemoteDatasourceImpl implements PostRemoteDatasource {
  final ApiClient _apiClient;

  PostRemoteDatasourceImpl(this._apiClient);

  @override
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await _apiClient.dio.get('posts');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        log('Fetched posts: $data');
        return data.map((json) => PostModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch posts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch posts: $e');
    }
  }

  @override
  Future<PostModel> createPost(PostModel post) async {
    try {
      final response = await _apiClient.dio.post(
        'posts',
        data: jsonEncode(post.toJson()),
      );
      return PostModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create post: $e');
    }
  }
}
