import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storeapp/core/routes/app_routes.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/core/utils/service_locator.dart';
import 'package:storeapp/feauters/home/data/repos/home_repo_impl.dart';
import 'package:storeapp/feauters/home/presentation/view_model/all_categories_cubit/all_categories_cubit.dart';
import 'package:storeapp/feauters/home/presentation/view_model/products_cubit/products_cubit.dart';

class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProductsCubit(getIt.get<HomeRepoImpl>())..getAllProducts(),
        ),
        BlocProvider(
          create: (context) =>
              CategoriesCubit(getIt.get<HomeRepoImpl>())..getAllCategories(),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(
          scaffoldBackgroundColor: Colors.white,

          textTheme: GoogleFonts.readexProTextTheme(
            ThemeData.light().textTheme,
          ),
        ),
        debugShowCheckedModeBanner: false,
        routes: AppRoutes.routes,
        initialRoute: AppRoutesName.initialRouteName,
      ),
    );
  }
}
