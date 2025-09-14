import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/routes/app_routes_name.dart';
import 'package:storeapp/core/utils/styels.dart';
import 'package:storeapp/core/utils/validators.dart';
import 'package:storeapp/core/utils/widgets/Custom_button.dart';
import 'package:storeapp/feauters/auth/presentation/view/widgets/custome_text_form_field.dart';
import 'package:storeapp/feauters/auth/presentation/view_model/auth_cubit/auth_cubit.dart';
import 'package:storeapp/feauters/auth/presentation/view_model/auth_cubit/auth_state.dart';
import 'package:storeapp/feauters/auth/data/models/user_model.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final TextEditingController _userName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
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
            child: ListView(
              children: [
                const Gap(20),
                const Text('Create an account', style: Styels.textstyle32),
                const Gap(8),
                const Text(
                  'Let’s create your account.',
                  style: Styels.textstyle16,
                ),
                const Gap(24),
                CustomeTextFormField(
                  controller: _userName,
                  hintText: 'Full Name',
                  inputType: TextInputType.text,
                  isVisable: false,
                  validator: (value) =>
                      value!.isEmpty ? 'Name cannot be empty' : null,
                ),
                const Gap(16),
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
                const Gap(16),
                CustomeTextFormField(
                  controller: _confirmPassword,
                  hintText: 'Confirm Password',
                  inputType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value!.isEmpty) return 'Confirm your password';
                    if (value != _password.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const Gap(55),
                state is AuthLoading
                    ? const Center(child: CircularProgressIndicator())
                    : GestureDetector(
                        onTap: () async {
                          if (_formKey.currentState!.validate()) {
                            int newId = await _getNextUserId(context);
                            final user = UserModel(
                              id: newId,
                              username: _userName.text.trim(),
                              email: _email.text.trim(),
                              password: _password.text,
                            );
                            context.read<AuthCubit>().register(user);
                          }
                        },
                        child: const CustomButton(text: 'Create Account'),
                      ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutesName.loginRouteName,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: Styels.textstyle16.copyWith(
                          color: const Color(0xff808080),
                        ),
                      ),
                      Text(
                        'Log In',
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

  Future<int> _getNextUserId(BuildContext context) async {
    return DateTime.now().millisecondsSinceEpoch.remainder(100000);
  }
}
