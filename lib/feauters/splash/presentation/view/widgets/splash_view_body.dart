import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/core/utils/assets_data.dart';
import 'package:storeapp/core/utils/screen_size.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    splahNavigation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SvgPicture.asset(
          AssetsData.logo,
          height: ScreenSize.getWidgethighet(percantage: .35, context: context),
          width: ScreenSize.getWidgetWidth(percantage: .5, context: context),
        ),
      ],
    );
  }

  void splahNavigation() {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, AppRoutesName.loginRouteName);
    });
  }
}
