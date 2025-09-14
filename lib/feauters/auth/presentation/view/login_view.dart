import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/utils/service_locator.dart';
import 'package:storeapp/feauters/auth/data/repos/auth_repo_impl.dart';
import 'package:storeapp/feauters/auth/presentation/view/widgets/login_view_body.dart';
import 'package:storeapp/feauters/auth/presentation/view_model/auth_cubit/auth_cubit.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AuthCubit(getIt.get<AuthRepoImpl>()),
        child: const LoginViewBody(),
      ),
    );
  }
}
