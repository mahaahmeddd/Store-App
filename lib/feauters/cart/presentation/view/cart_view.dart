import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/core/utils/service_locator.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/feauters/cart/data/repos/cart_repo_impl.dart';
import 'package:storeapp/feauters/cart/presentation/view/widgets/cart_view_body.dart';
import 'package:storeapp/feauters/cart/presentation/view_model/cubits/cart_items_cubit/cart_items_cubit.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CartItemsCubit(getIt.get<CartRepoImpl>())..getCartItems(),
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          elevation: 0,
          backgroundColor: Colors.white,
          title: Text('My Cart', style: Styels.textstyle24),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new),
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              AppRoutesName.mainLayoutRouteName,
            ),
          ),
        ),
        body: const CartViewBody(),
      ),
    );
  }
}
