import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HireUsApp());
}

class HireUsApp extends StatelessWidget {
  const HireUsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.surface,
    );

    return MaterialApp(
      title: 'HireUs',
      debugShowCheckedModeBanner: false,

      navigatorKey: AppAlert.navigatorKey,
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.josefinSansTextTheme(baseTheme.textTheme).apply(
          bodyColor: AppColors.textPrimary,
          displayColor: AppColors.textPrimary,
        ),
        primaryTextTheme: GoogleFonts.josefinSansTextTheme(
          baseTheme.primaryTextTheme,
        ),
      ),

      home: const LoginScreen(),
    );
  }
}