import 'package:dio_with_bloc/Practice/model/router_products_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RouterHomeScreen extends StatelessWidget {
  RouterHomeScreen({super.key});

  final List<RouterProductModel> productList = [
    RouterProductModel(id: 1, title: 'iPhone 15', price: 69999),
    RouterProductModel(id: 2, title: 'Samsung Galaxy S24', price: 74999),
    RouterProductModel(id: 3, title: 'OnePlus 12', price: 64999),
    RouterProductModel(id: 4, title: 'MacBook Air M3', price: 114999),
    RouterProductModel(id: 5, title: 'Sony Headphones', price: 8999),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: productList.length,
        itemBuilder: (context, index) {
          final prod = productList[index];
          return ListTile(
            onTap: () {
              // context.push('/router_detail/${prod.id}');
              context.pushNamed('router_detail', extra: prod.id);
            },
            title: Text(prod.title),
            subtitle: Text(prod.price.toString()),
          );
        },
      ),
    );
  }
}
