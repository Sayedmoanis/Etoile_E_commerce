import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theming/colors.dart';
import '../../login/ui/login_screen.dart';
import '../../login/ui/widgets/app_textbutton.dart';
import '../../login/ui/widgets/text_field.dart';
import '../logic/reset_pass_cubit.dart';
import '../logic/resetpass_state.dart';

class ResetpasswordScreen extends StatelessWidget {
  final String? email;

  ResetpasswordScreen({super.key, this.email});

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getit<ResetPassCubit>(),
      child: Scaffold(
        backgroundColor: ColorManager.primaryColor,
        body: SafeArea(
          child: BlocListener<ResetPassCubit, ResetpassState>(
            listener: (context, state) {
              if (state is ResetpassSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Password reset successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              } else if (state is ResetpassFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 100),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Reset Password',
                          style: TextStyle(
                            fontSize: 32,
                            fontFamily: 'robotoslab',
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        child: Text(
                          'Enter your new password to reset your account\npassword securely.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                            height: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      CustomTextFormField(
                        controller: passwordController,
                        hintText: 'new password',
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your new password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        controller: confirmPasswordController,
                        hintText: 'confirm new password',
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your new password';
                          }
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      BlocBuilder<ResetPassCubit, ResetpassState>(
                        builder: (context, state) {
                          return Align(
                            alignment: Alignment.center,
                            child: state is ResetpassLoading
                                ? const CircularProgressIndicator()
                                : AppTextButton(
                                    buttonText: 'Reset Password',
                                    textStyle: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    onPressed: () {
                                      log('$email');

                                      if (formKey.currentState!.validate()) {
                                        if (email != null) {
                                          context
                                              .read<ResetPassCubit>()
                                              .resetpassword(
                                                email: email!,
                                                newPassword: passwordController
                                                    .text
                                                    .trim(),
                                              );
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text('Missing email'),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                        }
                                      }
                                    },
                                  ),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Align(
                        child: Text(
                          'password must be at least 6 characters long and\ninclude a mix of uppercase, lowercase, number and special characters.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
