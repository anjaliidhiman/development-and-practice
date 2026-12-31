import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/screens/create_post_screen.dart';
import 'package:dio_with_bloc/Practice/clean_archi/features/post/presentation/screens/postlist_screen.dart';
import 'package:go_router/go_router.dart';

class Routes {
  static final GoRouter AppRouter = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const PostlistScreen()),
      GoRoute(
        path: '/create-post',
        builder: (context, state) => const CreatePostScreen(),
      ),
    ],
  );
}
