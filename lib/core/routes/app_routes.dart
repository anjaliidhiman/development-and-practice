import 'package:clean_architecture/features/presentation/screens/create_task_screen.dart';
import 'package:clean_architecture/features/presentation/screens/tasks_screen.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static GoRouter routes = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const TasksScreen()),
      GoRoute(
        path: '/create_task',
        builder: (context, state) => const CreateTaskScreen(),
      ),
    ],
  );
}
