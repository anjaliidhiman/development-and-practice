import 'package:dio_with_bloc/Practice/bloc/post_bloc/post_event.dart';
import 'package:dio_with_bloc/Practice/bloc/post_bloc/post_state.dart';
import 'package:dio_with_bloc/Practice/services/api_services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final ApiServices apiServices;
  PostBloc(this.apiServices, {createPostUsecase}) : super(PostInitialState()) {
    on<PostAddEvent>((event, emit) async {
      try {
        emit(PostLoadingState());

        await apiServices.addPost(event.postModel);

        emit(PostAddedSuccessState(successMsg: 'Post is Posted successfully'));
      } catch (e) {
        emit(PostFailedState(err: e.toString()));
      }
    });
  }
}
