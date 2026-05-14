import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobitech/presentation/bloc/product_bloc.dart';
import 'package:mobitech/presentation/widgets/product_card.dart';
import 'package:mobitech/utils/snack_bar.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state.showError) {
            showSnackBar(context, "Something went wrong!");
            context.read<ProductBloc>().add(ResetErrorStateEvent());
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state.products.isNotEmpty) {
            return ListView.separated(
              padding: EdgeInsets.all(12),
              separatorBuilder: (context, index) => SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = state.products[index];
                return ProductCard(product: item);
              },
              itemCount: state.products.length,
            );
          }

          return SizedBox();
        },
      ),
    );
  }
}
