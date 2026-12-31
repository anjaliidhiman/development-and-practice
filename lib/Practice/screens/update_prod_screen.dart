import 'package:dio_with_bloc/Practice/bloc/update_bloc/update_event.dart';
import 'package:dio_with_bloc/Practice/bloc/update_bloc/update_state.dart';
import 'package:dio_with_bloc/Practice/model/product_model.dart';
import 'package:dio_with_bloc/practice/bloc/update_bloc/update_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateProductScreen extends StatelessWidget {
  UpdateProductScreen({super.key});

  final idController = TextEditingController();
  final titleController = TextEditingController();
  final priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final updateBloc = BlocProvider.of<UpdateBloc>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Update Product')),

      body: BlocConsumer<UpdateBloc, UpdateState>(
        bloc: updateBloc,
        builder: (context, state) {
          if (state is UpdateLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is UpdateFailedState) {
            return Center(child: Text(state.err.toString()));
          }

          if (state is UpdateSuccessState) {
            return Center(child: Text(state.successMsg.toString()));
          }

          return Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                TextField(
                  controller: idController,
                  decoration: const InputDecoration(labelText: 'Product ID'),
                ),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Product Title'),
                ),

                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Product Price'),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    updateBloc.add(
                      UpdateProductEvent(
                        productModel: ProductModel(
                          id: int.tryParse(idController.text),
                          title: titleController.text,
                          price: double.tryParse(priceController.text),
                        ),
                      ),
                    );
                  },
                  child: const Text('Update Product'),
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
