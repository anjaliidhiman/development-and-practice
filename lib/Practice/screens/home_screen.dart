import 'package:dio_with_bloc/Practice/bloc/get_bloc/product_state.dart';

import 'package:dio_with_bloc/practice/bloc/get_bloc/product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productBloc = BlocProvider.of<ProductBloc>(context);
    return Scaffold(
      body: BlocConsumer<ProductBloc, ProductState>(
        bloc: productBloc,
        builder: (context, state) {
          if (state is ProductLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is ProductLoadedState) {
            return ListView.builder(
              itemCount: state.productList.length,
              itemBuilder: (context, index) {
                final prod = state.productList[index];
                return ListTile(
                  title: Text(prod.title.toString()),
                  subtitle: Text(prod.description.toString()),
                );
              },
            );
          }

          return SizedBox();
        },
        listener: (context, state) {
          if (state is ProductLoadFailedState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.err.toString())));
          }
        },
      ),
    );
  }
}
