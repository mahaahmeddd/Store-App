import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/category_list.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/products_grid_view.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/search_bar_with_filtter.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(35),
          Text("Discover", style: Styels.textstyle32),
          Gap(16),
          SearchBarWithFiltter(),
          Gap(16),
          CategoryList(),
          Gap(16),
          ProductsGridView(),
        ],
      ),
    );
  }
}
