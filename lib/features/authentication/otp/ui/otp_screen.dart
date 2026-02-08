import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theming/colors.dart';
import '../../login/ui/login_screen.dart';
import '../../login/ui/widgets/app_textbutton.dart';
import '../../resetpassword/ui/resetpassword_screen.dart';
import '../logic/otp_cubit.dart';
import '../logic/otp_state.dart';
import 'widgets/otp_input_field.dart';

class OtpScreen extends StatelessWidget {
  final String? email;
  final bool resetPassword;

  const OtpScreen({super.key, this.email, this.resetPassword = false});

  @override
  Widget build(BuildContext context) {
    return _OtpScreenContent(email: email, resetPassword: resetPassword);
  }
}

class _OtpScreenContent extends StatefulWidget {
  final String? email;
  final bool resetPassword;

  const _OtpScreenContent({this.email, required this.resetPassword});

  @override
  State<_OtpScreenContent> createState() => _OtpScreenContentState();
}

class _OtpScreenContentState extends State<_OtpScreenContent> {
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;
  late Timer _timer;
  int _secondsRemaining = 600; // 10 minutes in seconds
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(6, (_) => TextEditingController());
    focusNodes = List.generate(6, (_) => FocusNode());

    // Request OTP when screen loads
    Future.microtask(() {
      if (widget.email != null && widget.email!.isNotEmpty) {
        context.read<OtpCubit>().requestOtp(email: widget.email!);
      }
    });

    // Start timer
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 600; // Reset to 10 minutes
    _canResend = false;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _canResend = true;
          timer.cancel();
        }
      });
    });
  }

  void _resendOtp() {
    if (_canResend && widget.email != null && widget.email!.isNotEmpty) {
      context.read<OtpCubit>().requestOtp(email: widget.email!);
      for (var controller in controllers) {
        controller.clear();
      }
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void handleInput(int index, String value) {
    if (value.isEmpty) {
      return;
    }

    if (value.length > 1) {
      controllers[index].text = value[0];
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      }
    } else {
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }
  }

  void handleBackspace(int index) {
    if (index > 0) {
      controllers[index - 1].clear();
      focusNodes[index - 1].requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 80),
                Text(
                  'Verification',
                  style: TextStyle(
                    fontSize: 32,
                    fontFamily: 'robotoslab',
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'We\'ve sent a 6-digit verification code to\nyour registered mobile number.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    6,
                    (index) => OtpInputField(
                      controller: controllers[index],
                      focusNode: focusNodes[index],
                      onChanged: (value) => handleInput(index, value),
                      onBackspace: () => handleBackspace(index),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                BlocConsumer<OtpCubit, OtpState>(
                  listener: (context, state) {
                    if (state is VerifyOtpSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('OTP verified successfully!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                      if (widget.resetPassword) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ResetpasswordScreen(email: widget.email ?? ''),
                          ),
                        );
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      }
                    } else if (state is VerifyOtpError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Didn\'t receive code? ',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                        TextButton(
                          onPressed: _canResend ? _resendOtp : null,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 0),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Resend code',
                            style: TextStyle(
                              fontSize: 13,
                              color: _canResend
                                  ? Color(0xFFFF6B6B)
                                  : Colors.grey[400],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFF0F0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time,
                        color: Color(0xFFFF6B6B),
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(_secondsRemaining ~/ 60).toString().padLeft(2, '0')}:${(_secondsRemaining % 60).toString().padLeft(2, '0')}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFFF6B6B),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                BlocBuilder<OtpCubit, OtpState>(
                  builder: (context, state) {
                    return Align(
                      alignment: Alignment.center,
                      child: state is VerifyOtpLoading
                          ? const CircularProgressIndicator()
                          : AppTextButton(
                              buttonText: 'Verify',
                              textStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              onPressed: () {
                                String otp = controllers
                                    .map((c) => c.text)
                                    .join();
                                if (otp.length == 6) {
                                  context.read<OtpCubit>().verifyOtp(
                                    email: widget.email ?? '',
                                    otp: otp,
                                  );
                                }
                              },
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
