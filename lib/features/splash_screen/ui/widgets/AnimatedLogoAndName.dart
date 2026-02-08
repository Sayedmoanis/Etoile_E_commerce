import 'package:flutter/material.dart';

class Animatedlogoandname extends StatelessWidget {
  const Animatedlogoandname({
    super.key,
    required this.logoSlide,
    required this.logoScale,
    required this.logoOpacity,
    required this.nameSlide,
    required this.nameOpacity,
  });

  final Animation<Offset> logoSlide;
  final Animation<double> logoScale;
  final Animation<double> logoOpacity;
  final Animation<Offset> nameSlide;
  final Animation<double> nameOpacity;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SlideTransition(
          position: logoSlide,
          child: ScaleTransition(
            scale: logoScale,
            child: FadeTransition(
              opacity: logoOpacity,
              child: Image.asset(
                'assets/images/logo1.png',
                width: 96,
                height: 96,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SlideTransition(
          position: nameSlide,
          child: FadeTransition(
            opacity: nameOpacity,
            child: Column(
              children: const [
                Text(
                  'Étoile',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',

                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'EXCELLENCE DEFINED BY QUALITY',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',

                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
