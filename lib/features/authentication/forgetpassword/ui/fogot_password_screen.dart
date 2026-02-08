import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theming/colors.dart';
import '../../login/ui/widgets/app_textbutton.dart';
import '../../login/ui/widgets/text_field.dart';
import '../../otp/data/repo/otp_repo.dart';
import '../../otp/ui/otp_screen_with_provider.dart';
import '../logic/forgotpass_cubit.dart';
import '../logic/forgotpass_state.dart';

class FogotPasswordScreen extends StatelessWidget {
  FogotPasswordScreen({super.key});

  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getit<ForgotpassCubit>(),
      child: Scaffold(
        backgroundColor: ColorManager.primaryColor,
        body: SafeArea(
          child: BlocListener<ForgotpassCubit, ForgotpassState>(
            listener: (context, state) {
              if (state is ForgotpassSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('otp sent successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
                final otpRepo = getit<OtpRepo>();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OtpScreenWithProvider(
                      otpRepo: otpRepo,
                      email: emailController.text.trim(),
                      resetPassword: true,
                    ),
                  ),
                );
              } else if (state is ForgotpassFailure) {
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
                          'Forgot Password',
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
                          'Enter your email address to receive a password reset link.\nand regain access to your account.',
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
                        controller: emailController,
                        hintText: 'email address',
                        prefixIcon: Icons.email_outlined,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email address';
                          }
                          if (!RegExp(
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                          ).hasMatch(value)) {
                            return 'Please enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      BlocBuilder<ForgotpassCubit, ForgotpassState>(
                        builder: (context, state) {
                          return Align(
                            alignment: Alignment.center,
                            child: AppTextButton(
                              buttonText: state is ForgotpassLoading
                                  ? 'Loading...'
                                  : 'continue',
                              textStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              onPressed: state is ForgotpassLoading
                                  ? () {}
                                  : () {
                                      if (formKey.currentState!.validate()) {
                                        context
                                            .read<ForgotpassCubit>()
                                            .forgotpassword(
                                              email: emailController.text
                                                  .trim(),
                                            );
                                      }
                                    },
                            ),
                          );
                        },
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
