import 'package:ecommerce/features/button_navigation/view/button_navigation.dart';
import 'package:ecommerce/features/home/ui/home_screen.dart';
import 'package:ecommerce/features/onboarding/onboarding_screen.dart';
import 'package:get/get.dart' as getx;

import '../../features/Category/ui/item_logo.dart';
import '../../features/authentication/login/ui/login_screen.dart';
import 'routes.dart';

class AppRouter {
  static final pages = [
    getx.GetPage(
      name: Routes.onboardingScreen,
      page: () => const OnboardingScreen(),
      transition: getx.Transition.fade,
    ),

    getx.GetPage(
      name: Routes.homeScreen,
      page: () => const HomeScreen(),
      transition: getx.Transition.fade,
    ),

    getx.GetPage(
      name: Routes.buttonNavigationbarScreen,
      page: () => const ButtonNavigationbarScreen(),
      transition: getx.Transition.fade,
    ),

    getx.GetPage(
      name: Routes.itemDetails,
      page: () => const ItemLogo(),
      transition: getx.Transition.fade,
    ),

    getx.GetPage(
      name: Routes.loginScreen,
      page: () => const LoginScreen(),
      transition: getx.Transition.fade,
    ),
  ];
}
