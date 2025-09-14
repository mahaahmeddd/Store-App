import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/widgets/Custom_button.dart';
import 'package:storeapp/feauters/cart/presentation/view/widgets/cart_list.dart';
import 'package:storeapp/feauters/cart/presentation/view/widgets/custom_cart_row.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        children: [
          CartList(),
          Gap(25),
          CustomCartRow(leftText: 'Sub-total', rightText: '5,870'),
          CustomCartRow(leftText: 'VAT (%)', rightText: '0,00'),
          CustomCartRow(leftText: 'Shipping fee', rightText: '80'),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(),
          ),
          CustomCartRow(leftText: 'Total', rightText: '5,950'),
          Gap(50),
          CustomButton(
            text: 'Go To Checkout',
            icon: Icon(Icons.arrow_forward_outlined, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
