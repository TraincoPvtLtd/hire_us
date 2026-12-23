import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

import 'edit_and_resubmit_screen.dart';

class ApplicationRejectedScreen extends StatelessWidget {
  final String rejectionReason;
  final bool profileVerified;
  final bool documentsVerified;
  final VoidCallback? onContactSupport;
  final VoidCallback? onEditResubmit;

  const ApplicationRejectedScreen({
    super.key,
    this.rejectionReason =
    'NIC back side image is blurry and unreadable.\nPlease upload a clear photo and resubmit.',
    this.profileVerified = true,
    this.documentsVerified = false,
    this.onContactSupport,
    this.onEditResubmit,
  });

  Widget _statusRow(String label, String status, bool verified) {
    final color = verified ? AppColors.success : AppColors.error;
    return Row(
      children: [
        Icon(
          verified ? Icons.check_circle : Icons.warning_rounded,
          color: color,
          size: 19,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.josefinSans(
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Text(
          status,
          style: GoogleFonts.josefinSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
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
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: HireUsLogo(width: 108),
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: Lottie.asset(
                      'assets/animations/Failed.json',
                      height: 210,
                      fit: BoxFit.contain,
                      repeat: true,
                      reverse: true,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 140,
                          child: Icon(
                            Icons.error_outline_rounded,
                            color: AppColors.error,
                            size: 72,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Application Rejected',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 29,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please review the feedback from HireUs Admin and update your details.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      border: Border.all(
                        color: AppColors.error.withValues(alpha: 0.45),
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          color: AppColors.error.withValues(alpha: 0.14),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Rejection Reason',
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.error,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Action Required',
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.surface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            rejectionReason,
                            style: GoogleFonts.josefinSans(
                              fontSize: 14,
                              color: AppColors.textPrimary,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        _statusRow(
                          'Basic Profile Info',
                          profileVerified ? 'Verified' : 'Needs Update',
                          profileVerified,
                        ),
                        const SizedBox(height: 10),
                        _statusRow(
                          'Uploaded Documents',
                          documentsVerified ? 'Verified' : 'Needs Update',
                          documentsVerified,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  HireUsButton(
                    text: 'Edit & Resubmit',
                    onPressed: () {
                      if (onEditResubmit != null) {
                        onEditResubmit!();
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditAndResubmitScreen(
                            rejectionReason: rejectionReason,
                            profileVerified: profileVerified,
                            nicFrontVerified: profileVerified,
                            nicBackVerified: documentsVerified,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        if (onContactSupport != null) {
                          onContactSupport!();
                        } else {
                          AppAlert.info(
                            context,
                            'Contact support is not connected yet.',
                          );
                        }
                      },
                      child: Text(
                        'Contact Support',
                        style: GoogleFonts.josefinSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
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