import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/otp_repo.dart';
import '../logic/otp_cubit.dart';
import 'otp_screen.dart';

class OtpScreenWithProvider extends StatelessWidget {
  final OtpRepo otpRepo;
  final String? email;
  final bool resetPassword;

  const OtpScreenWithProvider({
    super.key,
    required this.otpRepo,
    this.email,
    this.resetPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OtpCubit(otpRepo),
      child: OtpScreen(email: email, resetPassword: resetPassword),
    );
  }
}
