import 'package:dio_with_bloc/Practice/model/product_model.dart';

abstract class ProductState {}

class ProductInitialState extends ProductState {}

class ProductLoadingState extends ProductState {}

class ProductLoadedState extends ProductState {
  final List<ProductModel> productList;
  ProductLoadedState({required this.productList});
}

class ProductLoadFailedState extends ProductState {
  final String err;
  ProductLoadFailedState({required this.err});
}
