import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/login_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class SuccessScreen extends StatelessWidget {
  final VoidCallback? onFinish;

  const SuccessScreen({
    super.key,
    this.onFinish,
  });

  @override
  Widget build(BuildContext context) {
    return OnboardingPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const HireUsLogo(width: 108),
          const Spacer(flex: 2),
          Center(
            child: Lottie.asset(
              'assets/animations/success.json',
              height: 230,
              fit: BoxFit.contain,
              repeat: false,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 150,
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 96,
                    color: AppColors.success,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              'Success!',
              style: GoogleFonts.josefinSans(
                fontSize: 34,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Congratulations! You have been successfully\nauthenticated.',
              textAlign: TextAlign.center,
              style: GoogleFonts.josefinSans(
                fontSize: 14,
                height: 1.35,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const Spacer(flex: 3),
          HireUsButton(
            text: 'Finish',
            onPressed: () {
              if (onFinish != null) {
                onFinish!();
                return;
              }
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
          const SizedBox(height: 16),
          const PoweredByText(),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}