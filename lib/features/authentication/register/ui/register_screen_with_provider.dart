import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/register_repo.dart';
import '../logic/register_cubit.dart';
import 'register_screen.dart';

class RegisterScreenWithProvider extends StatelessWidget {
  final RegisterRepo registerRepo;

  const RegisterScreenWithProvider({super.key, required this.registerRepo});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(registerRepo),
      child: const RegisterScreen(),
    );
  }
}
