import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RouterSearchScreen extends StatelessWidget {
  final String keyword;
  const RouterSearchScreen({super.key, this.keyword = 'flutter'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.push('/router_search?keyword=$keyword');
          },
          child: Text('Next Screen - /router_search?keyword=$keyword'),
        ),
      ),
    );
  }
}
