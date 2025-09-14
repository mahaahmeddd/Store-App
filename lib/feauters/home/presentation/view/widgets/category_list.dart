import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/utils/loading_widgets/category_shimmer_list.dart';
import 'package:storeapp/core/utils/widgets/custom_error_widget.dart';
import 'package:storeapp/feauters/home/presentation/view/widgets/category_item.dart';
import 'package:storeapp/feauters/home/presentation/view_model/all_categories_cubit/all_categories_cubit.dart';
import 'package:storeapp/feauters/home/presentation/view_model/products_cubit/products_cubit.dart';

class CategoryList extends StatefulWidget {
  const CategoryList({super.key});

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  int? currentIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        if (state is CategoriesLoading) {
          return const CategoryShimmerList();
        } else if (state is CategoriesFailuer) {
          return CustomErrorWidget(message: state.errMessage);
        } else if (state is CategoriesSuccess) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(state.categories.length, (index) {
                return CategoryItem(
                  categoryname: state.categories[index],
                  isSelected: currentIndex == index,
                  onTap: () {
                    setState(() {
                      currentIndex = index;
                    });
                    BlocProvider.of<ProductsCubit>(
                      context,
                    ).getProductsByCategory(
                      categoryName: state.categories[index],
                    );
                  },
                );
              }),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
