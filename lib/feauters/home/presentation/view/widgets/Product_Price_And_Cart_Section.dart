import 'package:flutter/material.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/core/utils/widgets/Custom_button.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';

class ProductPriceAndCartSection extends StatelessWidget {
  const ProductPriceAndCartSection({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Price',
              style: Styels.textstyle16.copyWith(color: Color(0xff808080)),
            ),
            Text('\$ ${product.price}', style: Styels.textstyle24),
          ],
        ),
        Spacer(),
        CustomButton(
          text: "Add to cart",
          icon: Icon(Icons.shopping_bag_outlined, color: Colors.white),
          widthPercantage: .6,
        ),
      ],
    );
  }
}
