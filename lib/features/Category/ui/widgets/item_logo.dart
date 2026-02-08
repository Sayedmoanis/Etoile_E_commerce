import 'package:flutter/material.dart';

import '../../../onboarding/wiedgets/LogoWidget.dart';

class ItemLogo extends StatelessWidget {
  const ItemLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: const LogoWidget(),
      ),
    );
  }
}
