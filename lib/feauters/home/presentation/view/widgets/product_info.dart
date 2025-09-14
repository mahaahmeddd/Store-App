import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${product.title}', style: Styels.textstyle24),
        const Gap(13),
        Row(
          children: [
            Icon(Icons.star, color: Color(0xffFFA928)),
            const Gap(6),
            Text('${product.rating?.rate} ', style: Styels.textstyle16),
            Text(
              ' (${product.rating?.count} reviews)',
              style: Styels.textstyle16.copyWith(color: Color(0xff808080)),
            ),
          ],
        ),
        const Gap(13),

        Text(
          maxLines: 3,
          '${product.description}',
          style: Styels.textstyle16.copyWith(color: Color(0xff808080)),
        ),
      ],
    );
  }
}
