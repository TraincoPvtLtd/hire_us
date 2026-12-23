import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/individual_provider_reg_screen.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/residential_reg_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class RoleSelectionScreen extends StatefulWidget {
  final void Function(String role)? onContinue;

  const RoleSelectionScreen({
    super.key,
    this.onContinue,
  });

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  static const String _skilledWorker = 'Skilled Worker';
  static const String _residentialClient = 'Residential Client';

  String _selectedType = _skilledWorker;

  void _handleContinue() {
    if (widget.onContinue != null) {
      widget.onContinue!(_selectedType);
      return;
    }

    if (_selectedType == _residentialClient) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ResidentialRegScreen(),
        ),
      );

    }else{
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => const IndividualProviderRegScreen(),
        ),
      );
    }

    AppAlert.info(
      context,
      'Selected $_selectedType. Connect WorkerTypeScreen via onContinue.',
    );
  }

  Widget _roleCard(String title, String description, IconData icon) {
    final isSelected = _selectedType == title;

    return Material(
      color: isSelected ? AppColors.primaryDark : AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _selectedType = title),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 96),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? AppColors.primaryDark : AppColors.border,
              width: 1.2,
            ),
          ),
          child: Stack(
            children: [
              if (isSelected)
                const Positioned(
                  top: 0,
                  right: 0,
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.surface,
                    size: 18,
                  ),
                ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 24,
                      color: isSelected ? AppColors.surface : AppColors.primary,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? AppColors.surface
                            : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 12,
                        height: 1.3,
                        color: isSelected
                            ? AppColors.surface.withValues(alpha: 0.9)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const HireUsLogo(width: 108),
          const Spacer(),
          Center(
            child: Lottie.asset(
              'assets/animations/choose type.json',
              height: 195,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 140,
                  child: Icon(
                    Icons.groups_rounded,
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
              'Join HireUs',
              style: GoogleFonts.josefinSans(
                fontSize: 29,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              'Choose how you want to use the app',
              textAlign: TextAlign.center,
              style: GoogleFonts.josefinSans(
                fontSize: 13.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 330),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.35),
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    _roleCard(
                      _skilledWorker,
                      'Individual Provider or Contractor\nlooking for jobs',
                      Icons.construction_rounded,
                    ),
                    const SizedBox(height: 14),
                    _roleCard(
                      _residentialClient,
                      'Hire skilled workers or post gigs',
                      Icons.home_repair_service_rounded,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Spacer(),
          HireUsButton(
            text: 'Continue',
            icon: Icons.arrow_forward,
            onPressed: _handleContinue,
          ),
          const SizedBox(height: 14),
          const PoweredByText(fontSize: 13),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}