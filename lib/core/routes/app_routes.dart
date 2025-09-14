import 'package:flutter/material.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/feauters/auth/presentation/view/login_view.dart';
import 'package:storeapp/feauters/auth/presentation/view/sign_up.dart';
import 'package:storeapp/feauters/cart/presentation/view/cart_view.dart';
import 'package:storeapp/feauters/home/presentation/view/details_view.dart';
import 'package:storeapp/feauters/home/presentation/view/home_view.dart';
import 'package:storeapp/feauters/splash/presentation/view/splash_view.dart';
import 'package:storeapp/layout/main_layout.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
        AppRoutesName.initialRouteName: (context) => const SplashView(),
        AppRoutesName.loginRouteName: (context) => const LoginView(),
        AppRoutesName.signupRouteName: (context) => const SignUp(),
        AppRoutesName.mainLayoutRouteName: (context) => const MainLayout(),
        AppRoutesName.homeRouteName: (context) => const HomeView(),
        AppRoutesName.productDetailsRouteName: (context) => const DetailsView(),
        AppRoutesName.cartRouteName: (context) => const CartView(),
      };
}
