import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../register/data/repo/register_repo.dart';
import '../../../register/ui/register_screen_with_provider.dart';

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Don\'t have an account ?',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: 'Sign Up',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  final registerRepo = getit<RegisterRepo>();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RegisterScreenWithProvider(
                        registerRepo: registerRepo,
                      ),
                    ),
                  );
                },
            ),
          ],
        ),
      ),
    );
  }
}
