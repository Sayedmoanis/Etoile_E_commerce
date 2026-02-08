import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/storage/secure_storage_helper.dart';
import '../../../../core/theming/colors.dart';
import '../../../button_navigation/view/button_navigation.dart';
import '../logic/login_cubit.dart';
import '../logic/login_state.dart';
import 'widgets/app_textbutton.dart';
import 'widgets/dont_have_account_text.dart';
import 'widgets/forgot_pass.dart';
import 'widgets/terms_and_conditions_text.dart';
import 'widgets/text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return BlocProvider(
      create: (_) => getit<LoginCubit>(),
      child: Scaffold(
        backgroundColor: ColorManager.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 100),
                    // Log in heading
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Log in',
                        style: TextStyle(
                          fontSize: 32,
                          fontFamily: 'robotoslab',
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Description
                    Align(
                      child: Text(
                        textAlign: TextAlign.center,

                        'Enter your email and password to securely access your\naccount and manage your services.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Email Field
                    CustomTextFormField(
                      controller: emailController,
                      hintText: 'Email address',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Password Field
                    CustomTextFormField(
                      controller: passwordController,
                      hintText: 'Password',
                      prefixIcon: Icons.lock_outline,
                      isPassword: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Remember me and Forgot Password
                    const RememberAndForgotSection(),
                    const SizedBox(height: 32),

                    BlocConsumer<LoginCubit, LoginState>(
                      listener: (context, state) async {
                        if (state is LoginSuccess) {
                          // Save token
                          await SecureStorageHelper.saveToken(
                            state.message.data.token,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Login successful!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ButtonNavigationbarScreen(),
                            ),
                          );
                        } else if (state is LoginFailure) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.errorMessage),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      builder: (context, state) {
                        return Align(
                          alignment: Alignment.center,
                          child: state is LoginLoading
                              ? const CircularProgressIndicator()
                              : AppTextButton(
                                  buttonText: 'Log in',
                                  textStyle: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  onPressed: () {
                                    if (formKey.currentState!.validate()) {
                                      context.read<LoginCubit>().login(
                                        email: emailController.text,
                                        password: passwordController.text,
                                      );
                                    }
                                  },
                                ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    AlreadyHaveAccount(),
                    const SizedBox(height: 50),

                    const TermsAndConditionsText(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
