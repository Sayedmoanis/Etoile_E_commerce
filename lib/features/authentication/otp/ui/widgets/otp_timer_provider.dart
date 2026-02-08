import 'package:flutter/material.dart';

class OtpTimerProvider extends ChangeNotifier {
  int secondsRemaining = 48;
  late Future<void> countdownFuture;

  OtpTimerProvider() {
    startCountdown();
  }

  void startCountdown() {
    countdownFuture = Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (secondsRemaining > 0) {
        secondsRemaining--;
        notifyListeners();
        return true;
      }
      return false;
    });
  }

  void reset() {
    secondsRemaining = 48;
    startCountdown();
    notifyListeners();
  }
}
