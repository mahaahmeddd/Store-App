import 'package:flutter/material.dart';
import 'package:storeapp/feauters/splash/presentation/view/widgets/splash_view_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: const SplashViewBody(),
    );
  }
}
