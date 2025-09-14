import 'package:flutter/material.dart';
import 'package:storeapp/core/utils/loading_widgets/cart_item_shimmer.dart';

class CartShimmerList extends StatelessWidget {
  const CartShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) => const CartItemShimmer(),
    );
  }
}
