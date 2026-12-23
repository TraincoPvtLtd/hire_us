import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/login_screen.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/mobile_number_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

class ResidentialRegScreen extends StatefulWidget {
  const ResidentialRegScreen({super.key});

  @override
  State<ResidentialRegScreen> createState() => _ResidentialRegScreenState();
}

class _ResidentialRegScreenState extends State<ResidentialRegScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hidePassword = true;
  bool _hideConfirm = true;
  bool _acceptedTerms = false;
  bool _hasSubmitted = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  double _calculatePasswordStrength(String password) {
    if (password.isEmpty) return 0.0;
    double score = 0.0;
    if (password.length >= 8) score += 0.35;
    if (password.length >= 12) score += 0.15;
    if (RegExp(r'[A-Z]').hasMatch(password)) score += 0.15;
    if (RegExp(r'[a-z]').hasMatch(password)) score += 0.15;
    if (RegExp(r'\d').hasMatch(password)) score += 0.10;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score += 0.10;
    return score.clamp(0.0, 1.0);
  }

  Color _strengthColor(double strength) {
    if (strength < 0.4) return AppColors.error;
    if (strength < 0.75) return AppColors.accent;
    return AppColors.success;
  }

  String _strengthLabel(double strength) {
    if (strength <= 0) return '';
    if (strength < 0.4) return 'Weak password';
    if (strength < 0.75) return 'Medium password';
    return 'Strong password';
  }

  String? _validateUsername(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Please enter a username';
    if (trimmed.length < 3) return 'Username must be at least 3 characters';
    return null;
  }

  String? _validateEmail(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Please enter your email address';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed)) {
      return 'Invalid E-mail address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please enter a password';
    if (raw.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please re-enter your password';
    if (raw != _passwordController.text) return 'Passwords must match';
    return null;
  }

  void _register() {
    FocusScope.of(context).unfocus();
    setState(() => _hasSubmitted = true);

    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!_acceptedTerms) {
      AppAlert.warning(
        context,
        'Please accept the terms and privacy policy.',
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MobileNumberScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: OnboardingPage(
        minHeight: 780,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Center(
              child: HireUsLogo(width: 138),
            ),
            const SizedBox(height: 20),
            Text(
              'Create your\nAccount',
              style: GoogleFonts.josefinSans(
                fontSize: 29,
                height: 1.1,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Create an account to continue',
              style: GoogleFonts.josefinSans(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            AutofillGroup(
              child: Form(
                key: _formKey,
                autovalidateMode: _hasSubmitted
                    ? AutovalidateMode.onUserInteraction
                    : AutovalidateMode.disabled,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _usernameController,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.newUsername],
                      style: GoogleFonts.josefinSans(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Username',
                        hintStyle: GoogleFonts.josefinSans(
                          fontSize: 13.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      validator: _validateUsername,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      enableSuggestions: false,
                      autofillHints: const [AutofillHints.email],
                      style: GoogleFonts.josefinSans(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'E-mail',
                        hintStyle: GoogleFonts.josefinSans(
                          fontSize: 13.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _hidePassword,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      enableSuggestions: false,
                      autofillHints: const [AutofillHints.newPassword],
                      style: GoogleFonts.josefinSans(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Password',
                        hintStyle: GoogleFonts.josefinSans(
                          fontSize: 13.5,
                          color: AppColors.textSecondary,
                        ),
                        suffixIcon: IconButton(
                          tooltip: _hidePassword
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () {
                            setState(() => _hidePassword = !_hidePassword);
                          },
                          icon: Icon(
                            _hidePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),
                      ),
                      validator: _validatePassword,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _confirmController,
                      obscureText: _hideConfirm,
                      textInputAction: TextInputAction.done,
                      autocorrect: false,
                      enableSuggestions: false,
                      autofillHints: const [AutofillHints.newPassword],
                      onFieldSubmitted: (_) => _register(),
                      style: GoogleFonts.josefinSans(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Re-enter Password',
                        hintStyle: GoogleFonts.josefinSans(
                          fontSize: 13.5,
                          color: AppColors.textSecondary,
                        ),
                        suffixIcon: IconButton(
                          tooltip: _hideConfirm
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () {
                            setState(() => _hideConfirm = !_hideConfirm);
                          },
                          icon: Icon(
                            _hideConfirm
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),
                      ),
                      validator: _validateConfirmPassword,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _passwordController,
              builder: (context, value, _) {
                final strength = _calculatePasswordStrength(value.text);
                final color = _strengthColor(strength);
                final label = _strengthLabel(strength);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: strength,
                        backgroundColor: AppColors.background,
                        color: color,
                        minHeight: 6,
                      ),
                    ),
                    if (label.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          label,
                          style: GoogleFonts.josefinSans(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => setState(() => _acceptedTerms = !_acceptedTerms),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Checkbox(
                      value: _acceptedTerms,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      onChanged: (value) {
                        setState(() => _acceptedTerms = value ?? false);
                      },
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'I accept the terms and privacy policy',
                        style: GoogleFonts.josefinSans(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            HireUsButton(
              text: 'Register',
              onPressed: _register,
            ),
            const SizedBox(height: 12),
            const OrDivider(),
            const SizedBox(height: 12),
            SocialLoginButton(
              text: 'Continue with Google',
              isGoogle: true,
              onPressed: () {
                AppAlert.info(
                  context,
                  'Google sign up is not connected yet.',
                );
              },
            ),
            const SizedBox(height: 8),
            SocialLoginButton(
              text: 'Continue with Facebook',
              isGoogle: false,
              onPressed: () {
                AppAlert.info(
                  context,
                  'Facebook sign up is not connected yet.',
                );
              },
            ),
            const Spacer(),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Already have an account?',
                    style: GoogleFonts.josefinSans(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Sign In',
                      style: GoogleFonts.josefinSans(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}