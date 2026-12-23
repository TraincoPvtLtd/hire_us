import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class ApprovalStatusScreen extends StatefulWidget {
  final String statusLabel;
  final bool profileSubmitted;
  final bool documentsUploaded;
  final bool adminReviewComplete;
  final Future<void> Function()? onRefresh;
  final VoidCallback? onContactSupport;

  const ApprovalStatusScreen({
    super.key,
    this.statusLabel = 'Pending Approval',
    this.profileSubmitted = true,
    this.documentsUploaded = true,
    this.adminReviewComplete = false,
    this.onRefresh,
    this.onContactSupport,
  });

  @override
  State<ApprovalStatusScreen> createState() => _ApprovalStatusScreenState();
}

class _ApprovalStatusScreenState extends State<ApprovalStatusScreen> {
  bool _isRefreshing = false;

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;
    setState(() => _isRefreshing = true);
    try {
      if (widget.onRefresh != null) {
        await widget.onRefresh!();
      } else {
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        AppAlert.info(context, 'Your application is still under review.');
      }
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Unable to refresh status right now.');
    } finally {
      if (mounted) {
        setState(() => _isRefreshing = false);
      }
    }
  }

  Widget _statusRow(String label, bool complete) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Icon(
            complete ? Icons.check_circle : Icons.circle,
            color: complete ? AppColors.success : AppColors.border,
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor =
    widget.adminReviewComplete ? AppColors.success : AppColors.accent;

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
                  const SizedBox(height: 16),
                  Center(
                    child: Lottie.asset(
                      'assets/animations/Profile Scanning.json',
                      height: 215,
                      fit: BoxFit.contain,
                      repeat: true,
                      reverse: true,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 140,
                          child: Icon(
                            Icons.hourglass_top_rounded,
                            color: AppColors.primary,
                            size: 72,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Application Under\nReview',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 29,
                      fontWeight: FontWeight.w600,
                      height: 1.08,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your profile and documents have been submitted for Admin verification.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      border: Border.all(color: AppColors.primary),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              'Status',
                              style: GoogleFonts.josefinSans(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: badgeColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                widget.statusLabel,
                                style: GoogleFonts.josefinSans(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.surface,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 18, color: AppColors.border),
                        _statusRow(
                          'Profile Details Submitted',
                          widget.profileSubmitted,
                        ),
                        _statusRow(
                          'Documents Uploaded',
                          widget.documentsUploaded,
                        ),
                        _statusRow(
                          'Admin Review in Progress',
                          widget.adminReviewComplete,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/icons/icons8-bell-50.png',
                          width: 22,
                          height: 22,
                          color: AppColors.primary,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.notifications_active_outlined,
                              size: 22,
                              color: AppColors.primary,
                            );
                          },
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'We will notify you as soon as your account is approved.',
                            style: GoogleFonts.josefinSans(
                              fontSize: 13,
                              color: AppColors.textPrimary,
                              height: 1.25,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  HireUsButton(
                    text: _isRefreshing ? 'Refreshing...' : 'Refresh Status',
                    onPressed: _handleRefresh,
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        if (widget.onContactSupport != null) {
                          widget.onContactSupport!();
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