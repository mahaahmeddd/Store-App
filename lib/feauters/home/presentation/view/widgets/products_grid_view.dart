import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/utils/widgets/custom_error_widget.dart';
import 'package:storeapp/core/utils/loading_widgets/product_shimmer_grid.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/product_item.dart';
import 'package:storeapp/feauters/home/presentation/view_model/products_cubit/products_cubit.dart';

class ProductsGridView extends StatelessWidget {
  const ProductsGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (BuildContext context, state) {
        if (state is ProductsLoading) {
          return const ProductShimmerGrid();
        } else if (state is ProductsFailuer) {
          return CustomErrorWidget(message: state.errMessage);
        } else if (state is ProductsSuccess) {
          return Expanded(
            child: GridView.builder(
              itemCount: state.products.length,
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 50,
                mainAxisSpacing: 5,
                childAspectRatio: .45,
              ),
              itemBuilder: (BuildContext context, int index) {
                return ProductItem(product: state.products[index]);
              },
            ),
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
