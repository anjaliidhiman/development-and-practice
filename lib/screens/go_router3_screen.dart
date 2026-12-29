import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GoRouter3Screen extends StatelessWidget {
  final List<String> nameList;
  const GoRouter3Screen({super.key, required this.nameList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('3 Screen')),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: nameList.length,
                itemBuilder: (context, index) {
                  final singleName = nameList[index];
                  return ListTile(title: Text(singleName));
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.go('/go1');
              },
              child: Text('Go back to Screen 1'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
