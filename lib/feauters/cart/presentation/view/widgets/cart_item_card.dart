import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/screen_size.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/feauters/cart/data/models/cart/cart.dart';
import 'quantity_button.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key, required this.cartItem});

  final Cart cartItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: ScreenSize.getWidgethighet(percantage: .13, context: context),
      margin: EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/tshirt.png', width: 85, height: 80),
          const Gap(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Regular Fit Slogan',
                  style: Styels.textstyle14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Size L",
                  style: Styels.textstyle14.copyWith(
                    color: const Color(0xff808080),
                  ),
                ),
                const Spacer(),
                Text(
                  '\$ 1,190',
                  style: Styels.textstyle14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(Icons.delete, color: Colors.red),
              const Spacer(),
              Row(
                children: const [
                  QuantityButton(icon: FontAwesomeIcons.plus),
                  Gap(10),
                  Text('1', style: Styels.textstyle18),
                  Gap(10),
                  QuantityButton(icon: FontAwesomeIcons.minus),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
