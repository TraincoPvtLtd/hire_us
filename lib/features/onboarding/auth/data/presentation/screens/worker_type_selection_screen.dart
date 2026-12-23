import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class WorkerTypeScreen extends StatefulWidget {
  final void Function(String workerType)? onContinue;

  const WorkerTypeScreen({
    super.key,
    this.onContinue,
  });

  @override
  State<WorkerTypeScreen> createState() => _WorkerTypeScreenState();
}

class _WorkerTypeScreenState extends State<WorkerTypeScreen> {
  static const String _individual = 'Individual Provider';
  static const String _contractor = 'Contractor';

  String _selectedType = _individual;

  void _handleContinue() {
    if (widget.onContinue != null) {
      widget.onContinue!(_selectedType);
      return;
    }
    AppAlert.info(context, 'Selected $_selectedType.');
  }

  Widget _workerCard({
    required String title,
    required String description,
    required String animation,
    required List<String> tags,
    required IconData fallbackIcon,
  }) {
    final isSelected = _selectedType == title;
    final backgroundColor =
    isSelected ? AppColors.primaryDark : AppColors.surface;
    final textColor = isSelected ? AppColors.surface : AppColors.textPrimary;
    final secondaryTextColor = isSelected
        ? AppColors.surface.withValues(alpha: 0.88)
        : AppColors.textSecondary;
    final tagBgColor = isSelected
        ? AppColors.surface.withValues(alpha: 0.2)
        : AppColors.background;
    final tagBorderColor =
    isSelected ? Colors.transparent : AppColors.border;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _selectedType = title),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 172),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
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
                    size: 20,
                  ),
                ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Lottie.asset(
                      animation,
                      height: 66,
                      width: 86,
                      fit: BoxFit.contain,
                      animate: true,
                      repeat: true,
                      errorBuilder: (context, error, stackTrace) {
                        return SizedBox(
                          height: 66,
                          child: Icon(
                            fallbackIcon,
                            size: 46,
                            color:
                            isSelected ? AppColors.surface : AppColors.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 12.5,
                        height: 1.35,
                        color: secondaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 6,
                      children: tags.map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: tagBgColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: tagBorderColor),
                          ),
                          child: Text(
                            tag,
                            style: GoogleFonts.josefinSans(
                              fontSize: 11,
                              color: textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      }).toList(),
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
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: HireUsLogo(width: 108),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Select Worker Type',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 29,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose how you want to register as a provider',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 28),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 340),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Column(
                        children: [
                          _workerCard(
                            title: _individual,
                            description:
                            'Single worker offering services like plumbing, electrical, or welding',
                            animation:
                            'assets/animations/Femenine_Color_palette_of_a_painter.json',
                            tags: const ['NIC Required', 'Single Worker'],
                            fallbackIcon: Icons.engineering_rounded,
                          ),
                          const SizedBox(height: 18),
                          _workerCard(
                            title: _contractor,
                            description:
                            'Registered business offering services across multiple working areas',
                            animation: 'assets/animations/Engineering.json',
                            tags: const ['BR Certificate', 'Company Logo'],
                            fallbackIcon: Icons.business_center_rounded,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  HireUsButton(
                    text: 'Continue',
                    icon: Icons.arrow_forward,
                    onPressed: _handleContinue,
                  ),
                  const SizedBox(height: 16),
                  const PoweredByText(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}