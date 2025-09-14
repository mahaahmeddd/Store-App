import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/core/utils/widgets/custom_loading_widget.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutesName.productDetailsRouteName,
        arguments: product,
      ),
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: CachedNetworkImage(
                width: 170,
                height: 185,
                fit: BoxFit.fill,
                imageUrl: product.image ?? '',
                placeholder: (context, url) =>
                    const Center(child: CustomLoadingWidget()),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.error_outline, color: Colors.red),
              ),
            ),
            const Gap(8),
            Text(
              product.title ?? "",
              overflow: TextOverflow.ellipsis,
              style: Styels.textstyle16.copyWith(fontWeight: FontWeight.w600),
              maxLines: 4,
            ),
            const Gap(3),
            Text(
              '\$ ${product.price}',
              style: Styels.textstyle12.copyWith(color: Color(0xff808080)),
            ),
          ],
        ),
      ),
    );
  }
}
