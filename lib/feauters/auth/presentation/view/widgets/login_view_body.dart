import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/validators.dart';
import 'package:storeapp/core/utils/widgets/Custom_button.dart';

import 'package:storeapp/feauters/auth/presentation/view/widgets/custome_text_form_field.dart';
import 'package:storeapp/feauters/auth/presentation/view_model/auth_cubit/auth_cubit.dart';
import 'package:storeapp/feauters/auth/data/models/user_model.dart';
import 'package:storeapp/feauters/auth/presentation/view_model/auth_cubit/auth_state.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          _showError(state.message);
        } else if (state is AuthSuccess) {
          Navigator.pushReplacementNamed(
            context,
            AppRoutesName.mainLayoutRouteName,
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(35),
                const Text('Login to your account', style: Styels.textstyle32),
                const Gap(8),
                const Text(
                  'It’s great to see you again.',
                  style: Styels.textstyle16,
                ),
                const Gap(24),
                CustomeTextFormField(
                  controller: _email,
                  hintText: 'Email',
                  isVisable: false,
                  inputType: TextInputType.emailAddress,
                  validator: Validator.validateEmail,
                ),
                const Gap(16),
                CustomeTextFormField(
                  controller: _password,
                  hintText: 'Password',
                  inputType: TextInputType.visiblePassword,
                  validator: Validator.validatePassword,
                ),
                const Gap(55),
                state is AuthLoading
                    ? const Center(child: CircularProgressIndicator())
                    : GestureDetector(
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            final user = UserModel(
                              id: 0,
                              username: _email.text.trim(),
                              password: _password.text,
                              email: _email.text.trim(),
                            );
                            context.read<AuthCubit>().login(user);
                          }
                        },
                        child: const CustomButton(text: 'Sign In'),
                      ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutesName.signupRouteName,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don’t have an account? ',
                        style: Styels.textstyle16.copyWith(
                          color: const Color(0xff808080),
                        ),
                      ),
                      Text(
                        'Join',
                        style: Styels.textstyle16.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
