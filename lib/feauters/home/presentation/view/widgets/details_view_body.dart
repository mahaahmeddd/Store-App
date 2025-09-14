import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/screen_size.dart';
import 'package:storeapp/core/utils/widgets/custom_loading_widget.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/Product_Price_And_Cart_Section.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/product_info.dart';

class DetailsViewBody extends StatelessWidget {
  const DetailsViewBody({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          CachedNetworkImage(
            height: ScreenSize.getWidgethighet(
              percantage: .4,
              context: context,
            ),
            fit: BoxFit.fill,
            imageUrl: product.image ?? '',
            placeholder: (context, url) =>
                const Center(child: CustomLoadingWidget()),
            errorWidget: (context, url, error) =>
                const Icon(Icons.error_outline, color: Colors.red),
          ),
          const Gap(12),
          ProductInfo(product: product),
          const Spacer(),
          const Divider(),
          const Gap(20),
          ProductPriceAndCartSection(product: product),
        ],
      ),
    );
  }
}
