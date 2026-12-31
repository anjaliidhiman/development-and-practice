import 'package:dio_with_bloc/Practice/model/product_model.dart';

abstract class UpdateEvent {}

class UpdateProductEvent extends UpdateEvent {
  final ProductModel productModel;
  UpdateProductEvent({required this.productModel});
}
