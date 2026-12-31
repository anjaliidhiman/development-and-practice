import 'package:dio_with_bloc/Practice/bloc/get_bloc/product_event.dart';
import 'package:dio_with_bloc/Practice/bloc/get_bloc/product_state.dart';
import 'package:dio_with_bloc/Practice/services/api_services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ApiServices apiServices;
  ProductBloc(this.apiServices) : super(ProductInitialState()) {
    on<ProductFetchEvent>((event, emit) async {
      try {
        emit(ProductLoadingState());

        final fetchProds = await apiServices.fetchProducts();

        emit(ProductLoadedState(productList: fetchProds));
      } catch (e) {
        emit(ProductLoadFailedState(err: e.toString()));
      }
    });
  }
}
