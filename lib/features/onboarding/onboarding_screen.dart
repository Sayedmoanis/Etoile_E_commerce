import 'package:ecommerce/core/routing/routes.dart';
import 'package:ecommerce/features/onboarding/wiedgets/LogoWidget.dart';
import 'package:ecommerce/features/onboarding/wiedgets/NextButtonWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'wiedgets/OnboardingPageWidget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentIndex = 0;

  final List<OnboardingPageData> _pages = [
    OnboardingPageData(
      title: 'Discover the\nLatest Trends',
      description:
          'Curated collections from the world\'s most sought-after designers, tailored to your unique style.',
      image: 'assets/images/model1.jpg',
      bgColor: const Color(0xFFF5F5F5),
      imageWidget: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.grey[300],
        ),
      ),
    ),
    OnboardingPageData(
      title: 'Smart & Fast\nShopping',
      description:
          'Experience a checkout process designed for speed. Our AI-driven engine predicts your needs for a truly frictionless journey.',
      image: 'assets/images/model2.jpg',
      bgColor: const Color(0xFFF5F5F5),
    ),
    OnboardingPageData(
      title: 'Express\nPremium Delivery',
      description:
          'Experience the gold standard of logistics. Your curated selections delivered to your doorstep with uncompromising speed and care.',
      image: 'assets/images/model3.jpg',
      bgColor: const Color(0xFFF5F5F5),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _skipOnboarding() {
    Get.toNamed(Routes.loginScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return OnboardingPageWidget(page: _pages[index]);
            },
          ),
          LogoWidget(),
          SkipButtonWidget(onSkip: _skipOnboarding),
          BottomControlsWidget(
            currentIndex: _currentIndex,
            totalPages: _pages.length,
            onSkip: _skipOnboarding,
            onNext: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
            },
          ),
        ],
      ),
    );
  }
}

class SkipButtonWidget extends StatelessWidget {
  final VoidCallback onSkip;

  const SkipButtonWidget({super.key, required this.onSkip});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      right: 20,
      child: GestureDetector(
        onTap: onSkip,
        child: const Text(
          'Skip',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}

class DotsIndicatorWidget extends StatelessWidget {
  final int currentIndex;
  final int totalPages;

  const DotsIndicatorWidget({
    super.key,
    required this.currentIndex,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalPages,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? 24 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? const Color(0xFF1F7A8A)
                : const Color(0xFFD1D5DB),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
    );
  }
}

class BottomControlsWidget extends StatelessWidget {
  final int currentIndex;
  final int totalPages;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  const BottomControlsWidget({
    super.key,
    required this.currentIndex,
    required this.totalPages,
    required this.onSkip,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Column(
        children: [
          DotsIndicatorWidget(
            currentIndex: currentIndex,
            totalPages: totalPages,
          ),
          const SizedBox(height: 30),
          NextButtonWidget(
            currentIndex: currentIndex,
            totalPages: totalPages,
            onNext: onNext,
            onSkip: onSkip,
          ),
        ],
      ),
    );
  }
}

class OnboardingPageData {
  final String title;
  final String description;
  final String image;
  final Color bgColor;
  final Widget? imageWidget;

  OnboardingPageData({
    required this.title,
    required this.description,
    required this.image,
    required this.bgColor,
    this.imageWidget,
  });
}
