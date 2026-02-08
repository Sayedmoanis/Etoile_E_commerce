import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      left: 20,
      child: Row(
        children: [
          Image.asset('assets/images/logo1.png', width: 30, height: 30),
          const SizedBox(width: 8),
          const Text(
            'Étoile',
            style: TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F7A8A),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
