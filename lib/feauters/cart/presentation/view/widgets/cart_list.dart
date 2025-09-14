import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/utils/loading_widgets/cart_itetm_shimmer_list.dart';
import 'package:storeapp/core/utils/widgets/custom_error_widget.dart';
import 'package:storeapp/feauters/cart/presentation/view/widgets/cart_item_card.dart';
import 'package:storeapp/feauters/cart/presentation/view_model/cubits/cart_items_cubit/cart_items_cubit.dart';

class CartList extends StatelessWidget {
  const CartList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartItemsCubit, CartItemsState>(
      builder: (BuildContext context, state) {
        if (state is CartItemsLoading) {
          return const CartShimmerList();
        } else if (state is CartItemsFailuer) {
          return CustomErrorWidget(message: state.errMessage);
        } else if (state is CartItemsSuccess) {
          return Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              physics: const BouncingScrollPhysics(),
              itemCount: state.cartItems.length,
              itemBuilder: (BuildContext context, int index) {
                return CartItemCard(cartItem: state.cartItems[index]);
              },
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
