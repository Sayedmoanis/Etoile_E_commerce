import 'package:flutter/material.dart';

import '../../../onboarding/wiedgets/LogoWidget.dart';
import 'explore_body.dart';

class ExploreScreenBody extends StatelessWidget {
  const ExploreScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: LogoWidget(),
              ),
            ),
            const Expanded(child: ExploreBody()),
          ],
        ),
      ),
    );
  }
}
