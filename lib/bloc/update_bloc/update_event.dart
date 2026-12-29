import 'package:dio_with_bloc/model/product_model.dart';

abstract class UpdateEvent {}

class UpdateProductEvent extends UpdateEvent {
  final ProductModel productModel;
  UpdateProductEvent({required this.productModel});
}
