import 'package:flutter/material.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/details_view_body.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text('Details', style: Styels.textstyle24),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: DetailsViewBody(product: product),
    );
  }
}
