import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GoRouter2Screen extends StatelessWidget {
  final String name;
  const GoRouter2Screen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('2 Screen')),
      body: Center(
        child: Column(
          children: [
            Text(name),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.push('/go3', extra: ['anjali', 'dhiman', 'ram']);
              },
              child: Text('Go Screen 3'),
            ),
          ],
        ),
      ),
    );
  }
}
