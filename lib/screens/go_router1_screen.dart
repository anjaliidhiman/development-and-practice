import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GoRouter1Screen extends StatelessWidget {
  const GoRouter1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('1 Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.push('/go2', extra: 'Anjali');
          },
          child: Text('Go Screen 2'),
        ),
      ),
    );
  }
}
