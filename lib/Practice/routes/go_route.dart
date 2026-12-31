import 'package:dio_with_bloc/Practice/screens/go_router1_screen.dart';
import 'package:dio_with_bloc/Practice/screens/go_router2_screen.dart';
import 'package:dio_with_bloc/Practice/screens/go_router3_screen.dart';
import 'package:dio_with_bloc/Practice/screens/router_detail_screen.dart';
import 'package:dio_with_bloc/Practice/screens/router_home_screen.dart';
import 'package:dio_with_bloc/Practice/screens/router_search_screen.dart';

import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/router_search',
  routes: [
    GoRoute(
      path: '/router_search',
      builder: (context, state) {
        final keyword = state.uri.queryParameters['keyword'] ?? '';
        return RouterSearchScreen(keyword: keyword);
      },
    ),

    GoRoute(
      path: '/router_home',
      builder: (context, state) {
        return RouterHomeScreen();
      },
    ),
    GoRoute(
      path: '/router_detail',
      name: 'router_detail',
      builder: (context, state) {
        final id = state.extra as int;

        return RouterDetailScreen(id: id);
      },
    ),
    GoRoute(
      path: '/go1',
      builder: (context, state) {
        return GoRouter1Screen();
      },
    ),
    GoRoute(
      path: '/go2',
      builder: (context, state) {
        final name = state.extra as String;
        return GoRouter2Screen(name: name);
      },
    ),
    GoRoute(
      path: '/go3',
      builder: (context, state) {
        final names = state.extra as List<String>? ?? [];
        return GoRouter3Screen(nameList: names);
      },
    ),
  ],
);
