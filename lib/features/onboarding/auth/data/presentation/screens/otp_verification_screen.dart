import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/success_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  final Future<void> Function()? onResend;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    this.onResend,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _otpLength = 4;
  static const int _resendSeconds = 60;

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  Timer? _resendTimer;
  Timer? _navigationTimer;
  int _secondsRemaining = _resendSeconds;
  bool _isMovingNext = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_otpLength, (_) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (index) {
      final node = FocusNode(
        onKeyEvent: (focusNode, event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace &&
              _controllers[index].text.isEmpty &&
              index > 0) {
            _controllers[index - 1].clear();
            _focusNodes[index - 1].requestFocus();
            setState(() {
              _hasError = false;
              _isMovingNext = false;
            });
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
      );
      node.addListener(() {
        if (mounted) setState(() {});
      });
      return node;
    });
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _navigationTimer?.cancel();
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() => _secondsRemaining = _resendSeconds);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining -= 1);
      }
    });
  }

  String get _currentCode => _controllers.map((c) => c.text).join();

  void _onCodeChanged(int index, String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length >= _otpLength) {
      for (var i = 0; i < _otpLength; i++) {
        _controllers[i].text = digits[i];
        _controllers[i].selection = const TextSelection.collapsed(offset: 1);
      }
      FocusScope.of(context).unfocus();
      setState(() => _hasError = false);
      _verifyCode(autoTriggered: true);
      return;
    }

    if (digits.length > 1) {
      for (var i = 0; i < digits.length && (index + i) < _otpLength; i++) {
        _controllers[index + i].text = digits[i];
        _controllers[index + i].selection =
        const TextSelection.collapsed(offset: 1);
      }
      final nextIndex = (index + digits.length).clamp(0, _otpLength - 1);
      _focusNodes[nextIndex].requestFocus();
    } else if (digits.isNotEmpty) {
      if (index < _otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        FocusScope.of(context).unfocus();
      }
    } else if (index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    setState(() {
      _hasError = false;
      if (_currentCode.length < _otpLength) {
        _isMovingNext = false;
        _navigationTimer?.cancel();
      }
    });

    if (_currentCode.length == _otpLength) {
      _verifyCode(autoTriggered: true);
    }
  }

  void _verifyCode({bool autoTriggered = false}) {
    if (_isMovingNext) return;

    final code = _currentCode;
    if (code.length < _otpLength) {
      if (!autoTriggered) {
        setState(() => _hasError = true);
        AppAlert.warning(context, 'Please enter the 4-digit OTP code.');
      }
      return;
    }

    setState(() {
      _hasError = false;
      _isMovingNext = true;
    });
    FocusScope.of(context).unfocus();

    _navigationTimer?.cancel();
    _navigationTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      _isMovingNext = false;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SuccessScreen(),
        ),
      );
    });
  }

  Future<void> _handleResend() async {
    if (_secondsRemaining > 0) return;

    for (final controller in _controllers) {
      controller.clear();
    }
    setState(() {
      _hasError = false;
      _isMovingNext = false;
    });
    _navigationTimer?.cancel();
    _focusNodes.first.requestFocus();
    _startResendTimer();

    if (widget.onResend != null) {
      try {
        await widget.onResend!();
        if (!mounted) return;
        AppAlert.success(context, 'A new verification code has been sent.');
      } catch (_) {
        if (!mounted) return;
        AppAlert.error(context, 'Failed to resend OTP. Please try again.');
      }
    } else {
      AppAlert.info(context, 'Resend OTP is not connected yet.');
    }
  }

  Color _borderColorFor(int index, bool allFilled) {
    if (_hasError) return AppColors.error;
    if (allFilled) return AppColors.success;
    if (_focusNodes[index].hasFocus || _controllers[index].text.isNotEmpty) {
      return AppColors.primary;
    }
    return AppColors.border;
  }

  @override
  Widget build(BuildContext context) {
    final allFilled = _currentCode.length == _otpLength;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: OnboardingPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            const HireUsLogo(width: 108),
            const SizedBox(height: 28),
            Center(
              child: Lottie.asset(
                'assets/animations/otp verification.json',
                height: 195,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 140,
                    child: Icon(
                      Icons.mark_email_read_outlined,
                      size: 72,
                      color: AppColors.primary,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Enter Code',
                style: GoogleFonts.josefinSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                'Please type the OTP verification code sent to\n${widget.phoneNumber}',
                textAlign: TextAlign.center,
                style: GoogleFonts.josefinSans(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                  height: 1.35,
                ),
              ),
            ),
            const SizedBox(height: 36),
            Row(
              children: List.generate(_otpLength, (index) {
                final color = _borderColorFor(index, allFilled);
                return Expanded(
                  child: Padding(
                    padding:
                    EdgeInsets.only(right: index == _otpLength - 1 ? 0 : 12),
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      autofocus: index == 0,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      textInputAction: index == _otpLength - 1
                          ? TextInputAction.done
                          : TextInputAction.next,
                      autofillHints: index == 0
                          ? const [AutofillHints.oneTimeCode]
                          : null,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onTap: () {
                        final text = _controllers[index].text;
                        if (text.isNotEmpty) {
                          _controllers[index].selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: text.length,
                          );
                        }
                      },
                      style: GoogleFonts.josefinSans(
                        fontSize: 34,
                        fontWeight: FontWeight.w600,
                        color: _hasError
                            ? AppColors.error
                            : allFilled
                            ? AppColors.success
                            : AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        contentPadding:
                        const EdgeInsets.symmetric(vertical: 12),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: color, width: 3.5),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: color, width: 4),
                        ),
                      ),
                      onChanged: (value) => _onCodeChanged(index, value),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Center(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.center,
                children: [
                  Text(
                    "Didn't receive a code?",
                    style: GoogleFonts.josefinSans(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: _secondsRemaining == 0 ? _handleResend : null,
                    child: Text(
                      _secondsRemaining > 0
                          ? 'Resend in ${_secondsRemaining}s'
                          : 'Resend',
                      style: GoogleFonts.josefinSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _secondsRemaining > 0
                            ? AppColors.textSecondary
                            : AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            HireUsButton(
              text: _isMovingNext ? 'Verifying...' : 'Verify',
              onPressed: _verifyCode,
            ),
            const SizedBox(height: 16),
            const PoweredByText(),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}