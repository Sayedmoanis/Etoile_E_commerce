import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/dependency_injection.dart';
import '../logic/explore_cubit.dart';
import 'widgets/explore_screen_body.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getit<ExploreCubit>()..getCategories(),
      child: const Scaffold(body: ExploreScreenBody()),
    );
  }
}
