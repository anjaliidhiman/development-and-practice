import 'dart:developer';

import 'package:dio_with_bloc/Practice/bloc/update_bloc/update_event.dart';
import 'package:dio_with_bloc/Practice/bloc/update_bloc/update_state.dart';
import 'package:dio_with_bloc/Practice/services/api_services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateBloc extends Bloc<UpdateEvent, UpdateState> {
  final ApiServices apiServices;
  UpdateBloc(this.apiServices) : super(UpdateInitialState()) {
    on<UpdateProductEvent>((event, emit) async {
      try {
        emit(UpdateLoadingState());

        ///
        final res = await apiServices.updateProd(event.productModel);
        log('Updated Product: ${res.title} , ${res.id} , ${res.price}');

        ///
        emit(UpdateSuccessState(successMsg: '$res'));
      } catch (e) {
        emit(UpdateFailedState(err: e.toString()));
      }
    });
  }
}
