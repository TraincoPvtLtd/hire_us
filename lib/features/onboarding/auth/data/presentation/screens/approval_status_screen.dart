import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

class ApprovalStatusScreen extends StatelessWidget {
  const ApprovalStatusScreen({super.key});

  Widget statusRow(String label, bool complete) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            complete ? Icons.check_circle : Icons.circle,
            color: complete ? AppColors.success : const Color(0xFFD1D5DB),
            size: 19,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: GoogleFonts.josefinSans(fontSize: 14))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth.clamp(0.0, 420.0).toDouble();
              final scale = (constraints.maxHeight / 700).clamp(0.72, 1.0).toDouble();

              return Center(
                child: SizedBox(
                  width: width,
                  height: constraints.maxHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 8 * scale),
                      const Align(alignment: Alignment.centerLeft, child: HireUsLogo(width: 108)),
                      SizedBox(height: 12 * scale),
                      Expanded(
                        child: Center(
                          child: Lottie.asset(
                            'assets/animations/Profile Scanning.json',
                            height: 225,
                            fit: BoxFit.contain,
                            repeat: true,
                            reverse: true,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          'Application Under\nReview',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.josefinSans(fontSize: 30 * scale, height: 1.05, color: Colors.black),
                        ),
                      ),
                      SizedBox(height: 9 * scale),
                      Center(
                        child: Text(
                          'Your profile and documents have been submitted for Admin verification.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.josefinSans(fontSize: 14 * scale, color: AppColors.textSecondary),
                        ),
                      ),
                      SizedBox(height: 14 * scale),
                      Container(
                        padding: EdgeInsets.all(12 * scale),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.primary),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text('Status', style: GoogleFonts.josefinSans(fontSize: 17 * scale, fontWeight: FontWeight.w600)),
                                const Spacer(),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5 * scale),
                                  decoration: BoxDecoration(
                                    color: AppColors.accent,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text('Pending Approval', style: GoogleFonts.josefinSans(fontSize: 11 * scale, color: Colors.white)),
                                ),
                              ],
                            ),
                            Divider(height: 14 * scale),
                            statusRow('Profile Details Submitted', true),
                            statusRow('Documents Uploaded', true),
                            statusRow('Admin Review in Progress', false),
                          ],
                        ),
                      ),
                      SizedBox(height: 8 * scale),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 9 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB6CEE7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Image.asset('assets/icons/icons8-bell-50.png', width: 22, height: 22, color: AppColors.primary),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'We will notify you as soon as your account is approved.',
                                style: GoogleFonts.josefinSans(fontSize: 13 * scale),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10 * scale),
                      HireUsButton(text: 'Refresh Status', onPressed: () {}),
                      SizedBox(height: 14 * scale),
                      Center(child: Text('Contact Support', style: GoogleFonts.josefinSans(fontSize: 14 * scale, color: AppColors.textSecondary))),
                      SizedBox(height: 4 * scale),
                      const PoweredByText(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
