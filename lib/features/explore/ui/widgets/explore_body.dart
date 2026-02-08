import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theming/colors.dart';
import '../../logic/explore_cubit.dart';
import '../../logic/explore_state.dart';
import 'category_grid_view.dart';

class ExploreBody extends StatelessWidget {
  const ExploreBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 10.0,
        right: 10.0,
        bottom: 0.0,
        top: 0.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Explore',
            style: TextStyle(
              fontSize: 28.0,
              fontFamily: 'robotoslab',
              fontWeight: FontWeight.bold,
              color: ColorManager.accentColor,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: BlocBuilder<ExploreCubit, ExploreState>(
              builder: (context, state) {
                if (state.categoriesmodel != null) {
                  return CategoryGridView(
                    categories: state.categoriesmodel!.data,
                  );
                }
                if (state is ExploreLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ExploreError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
