import 'package:ecommerce/features/button_navigation/logic/button_navigation_state.dart';
import 'package:ecommerce/features/home/ui/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/dependency_injection.dart';
import '../../cart/ui/cart_screen.dart';
import '../../explore/ui/explore_screen.dart';
import '../../favourite/logic/favourite_cubit.dart';
import '../../favourite/ui/favourite_screen.dart';
import '../../order/ui/order_screen.dart';

class BottomNavigationCubit extends Cubit<BottomNavigationState> {
  BottomNavigationCubit() : super(BottomNavInitial());

  int currentIndex = 0;

  List<Widget> get screen => [
    HomeScreen(),
    ExploreScreen(),
    CartScreen(),
    BlocProvider(
      create: (_) => getit<FavouriteCubit>()..getallfavourites(),
      child: const FavouriteScreen(),
    ),
    OrderScreen(key: ValueKey(DateTime.now().millisecondsSinceEpoch)),
  ];

  void changeBottomState(int index) {
    currentIndex = index;
    emit(BottomNavSuccess());
  }
}
