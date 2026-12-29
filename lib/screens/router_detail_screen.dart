import 'package:flutter/material.dart';

class RouterDetailScreen extends StatelessWidget {
  final int id;
  const RouterDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(id.toString())));
  }
}
