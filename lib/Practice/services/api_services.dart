import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:dio_with_bloc/Practice/model/auth_model.dart';
import 'package:dio_with_bloc/Practice/model/post_model.dart';
import 'package:dio_with_bloc/Practice/model/product_model.dart';

class ApiServices {
  final Dio dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com/'));

  Future<List<ProductModel>> fetchProducts() async {
    final res = await dio.get('products');

    final data = res.data;

    final List<ProductModel> finalData = (data['products'] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();

    return finalData;
  }

  Future<PostModel> addPost(PostModel post) async {
    final response = await dio.post('posts/add', data: post.toJson());

    final data = response.data;

    log(data.toString());

    return PostModel.fromJson(data);
  }

  Future<ProductModel> updateProd(ProductModel prod) async {
    final res = await dio.put('products/${prod.id}', data: prod.toJson());

    final data = res.data;

    log('Updated API Data: $data');
    final finalData = ProductModel.fromJson(data);

    return finalData;
  }

  Future<AuthModel> authPostReq(AuthModel authModel) async {
    final res = await dio.post('auth/login', data: authModel.toJson());
    final data = res.data;
    log('--------${data.toString()}-------');
    final finalData = AuthModel.fromJson(data);
    return finalData;
  }
}
