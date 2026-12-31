import 'package:dio_with_bloc/Practice/model/post_model.dart';

abstract class PostEvent {}

class PostAddEvent extends PostEvent {
  final PostModel postModel;
  PostAddEvent({required this.postModel});
}
