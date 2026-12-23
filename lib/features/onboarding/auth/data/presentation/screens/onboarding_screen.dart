import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/login_screen.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/role_selection_screen.dart';
import 'package:hire_us/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class _OnboardingSlideData {
  final String badge;
  final String title;
  final String subtitle;
  final String animationPath;
  final IconData fallbackIcon;
  final Color accentColor;

  const _OnboardingSlideData({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.animationPath,
    required this.fallbackIcon,
    required this.accentColor,
  });
}

class OnboardingScreen extends StatefulWidget {
  final VoidCallback? onFinish;
  final VoidCallback? onSignIn;

  const OnboardingScreen({
    super.key,
    this.onFinish,
    this.onSignIn,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingSlideData> _slides = [
    _OnboardingSlideData(
      badge: 'Skilled Marketplace',
      title: 'Find Trusted\nSkilled Workers',
      subtitle:
      'Connect directly with electricians, plumbers, carpenters, masons, and contractors near you.',
      animationPath: 'assets/animations/Engineering.json',
      fallbackIcon: Icons.engineering_rounded,
      accentColor: AppColors.primary,
    ),
    _OnboardingSlideData(
      badge: 'Verified & Safe',
      title: 'Admin Verified\nProfiles',
      subtitle:
      'Every service provider is reviewed with NIC or Business Registration so you can hire with confidence.',
      animationPath: 'assets/animations/Profile Scanning.json',
      fallbackIcon: Icons.verified_user_rounded,
      accentColor: AppColors.success,
    ),
    _OnboardingSlideData(
      badge: 'Track & Earn',
      title: 'Manage Jobs &\nEarnings Easily',
      subtitle:
      'Accept nearby job requests, follow ongoing work, and keep track of payments and ratings in one place.',
      animationPath: 'assets/animations/Payments.json',
      fallbackIcon: Icons.account_balance_wallet_rounded,
      accentColor: AppColors.accent,
    ),
  ];

  final PageController _pageController = PageController();
  int _currentIndex = 0;

  bool get _isLastSlide => _currentIndex == _slides.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _completeOnboarding() {
    if (widget.onFinish != null) {
      widget.onFinish!();
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => const WelcomeScreen(),
      ),
    );
  }

  void _openSignIn() {
    if (widget.onSignIn != null) {
      widget.onSignIn!();
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  void _handleNext() {
    if (_isLastSlide) {
      _completeOnboarding();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildSlide(_OnboardingSlideData slide) {
    final tintColor = slide.accentColor.withValues(alpha: 0.12);

    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 290),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: tintColor,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: slide.accentColor.withValues(alpha: 0.22),
                ),
                boxShadow: [
                  BoxShadow(
                    color: slide.accentColor.withValues(alpha: 0.10),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: RepaintBoundary(
                child: AspectRatio(
                  aspectRatio: 1.05,
                  child: Lottie.asset(
                    slide.animationPath,
                    fit: BoxFit.contain,
                    animate: true,
                    repeat: true,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          slide.fallbackIcon,
                          size: 88,
                          color: slide.accentColor,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: tintColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                slide.badge,
                style: GoogleFonts.josefinSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: slide.accentColor == AppColors.accent
                      ? AppColors.accentDark
                      : slide.accentColor == AppColors.success
                      ? Color.lerp(
                    AppColors.success,
                    AppColors.textPrimary,
                    0.22,
                  )!
                      : AppColors.primary,
                  height: 1.05,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              slide.title,
              textAlign: TextAlign.center,
              style: GoogleFonts.josefinSans(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                height: 1.12,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                slide.subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.josefinSans(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_slides.length, (index) {
        final isActive = index == _currentIndex;
        final activeColor = _slides[index].accentColor;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              width: isActive ? 28 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? activeColor : AppColors.border,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 14, 6),
                    child: Row(
                      children: [
                        const HireUsLogo(width: 98),
                        const Spacer(),
                        IgnorePointer(
                          ignoring: _isLastSlide,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: _isLastSlide ? 0.0 : 1.0,
                            child: TextButton(
                              onPressed: _completeOnboarding,
                              child: Text(
                                'Skip',
                                style: GoogleFonts.josefinSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: _slides.length,
                      onPageChanged: (index) {
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        return _buildSlide(_slides[index]);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildIndicators(),
                        const SizedBox(height: 18),
                        HireUsButton(
                          text: _isLastSlide ? 'Get Started' : 'Next',
                          icon: Icons.arrow_forward,
                          onPressed: _handleNext,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account?',
                              style: GoogleFonts.josefinSans(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            TextButton(
                              onPressed: _openSignIn,
                              style: TextButton.styleFrom(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 6),
                                minimumSize: const Size(44, 34),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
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
                        const SizedBox(height: 4),
                        const PoweredByText(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}