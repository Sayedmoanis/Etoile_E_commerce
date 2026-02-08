import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/button_navigation_cubit.dart';
import '../logic/button_navigation_state.dart';

class ButtonNavigationbarScreen extends StatelessWidget {
  const ButtonNavigationbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BottomNavigationCubit(),
      child: BlocBuilder<BottomNavigationCubit, BottomNavigationState>(
        builder: (context, state) {
          final cubit = context.read<BottomNavigationCubit>();
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: Stack(
              children: [
                // Screen Content
                cubit.screen[cubit.currentIndex],
                // Bottom Navigation Bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          height: 70,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1F7A8A).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF1F7A8A).withOpacity(0.3),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFF1F7A8A,
                                ).withOpacity(0.15),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              navItem(
                                context: context,
                                index: 0,
                                icon: Icons.home,
                                label: 'Home',
                                isSelected: cubit.currentIndex == 0,
                              ),
                              navItem(
                                context: context,
                                index: 1,
                                icon: Icons.explore_rounded,
                                label: 'Explore',
                                isSelected: cubit.currentIndex == 1,
                              ),
                              navItem(
                                context: context,
                                index: 2,
                                icon: Icons.shopping_cart_outlined,
                                label: 'Cart',
                                isSelected: cubit.currentIndex == 2,
                              ),
                              navItem(
                                context: context,
                                index: 3,
                                icon: Icons.favorite,
                                label: 'Favorite',
                                isSelected: cubit.currentIndex == 3,
                              ),

                              navItem(
                                context: context,
                                index: 4,
                                icon: Icons.receipt_long_outlined,
                                label: 'Orders',
                                isSelected: cubit.currentIndex == 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget navItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
  }) {
    final cubit = context.read<BottomNavigationCubit>();
    return GestureDetector(
      onTap: () => cubit.changeBottomState(index),
      child: AnimatedScale(
        scale: isSelected ? 1.15 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.white70,
                size: 25,
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOutCubic,
              child: isSelected
                  ? Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
