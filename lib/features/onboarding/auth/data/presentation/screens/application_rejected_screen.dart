import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'edit_and_resubmit_screen.dart';

class ApplicationRejectedScreen extends StatelessWidget {
  const ApplicationRejectedScreen({super.key});

  Widget statusRow(String label, String status, bool verified) {
    final color = verified ? AppColors.success : AppColors.error;
    return Row(
      children: [
        Icon(verified ? Icons.check_circle : Icons.warning_rounded, color: color, size: 19),
        const SizedBox(width: 8),
        Expanded(child: Text(label, style: GoogleFonts.josefinSans(fontSize: 14))),
        Text(status, style: GoogleFonts.josefinSans(fontSize: 13, color: color)),
      ],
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
                      SizedBox(height: 16 * scale),
                      Expanded(
                        child: Center(
                          child: Lottie.asset(
                            'assets/animations/Failed.json',
                            height: 220,
                            fit: BoxFit.contain,
                            repeat: true,
                            reverse: true,
                          ),
                        ),
                      ),
                      SizedBox(height: 16 * scale),
                      Center(
                        child: Text('Application Rejected',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.josefinSans(fontSize: 30 * scale, color: Colors.black)),
                      ),
                      SizedBox(height: 9 * scale),
                      Center(
                        child: Text(
                          'Please review the feedback from HireUs Admin and update your details.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.josefinSans(fontSize: 14 * scale, color: AppColors.textSecondary),
                        ),
                      ),
                      SizedBox(height: 14 * scale),
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE8A0A0)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10 * scale),
                              color: const Color(0xFFFAD7D7),
                              child: Row(
                                children: [
                                  Expanded(child: Text('Rejection Reason', style: GoogleFonts.josefinSans(fontSize: 15 * scale, fontWeight: FontWeight.w600))),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5 * scale),
                                    decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(20)),
                                    child: Text('Action Required', style: GoogleFonts.josefinSans(fontSize: 11 * scale, color: Colors.white)),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(12 * scale),
                              child: Text(
                                'NIC back side image is blurry and unreadable.\nPlease upload a clear photo and resubmit.',
                                style: GoogleFonts.josefinSans(fontSize: 14 * scale, color: Colors.black87),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12 * scale),
                      Container(
                        padding: EdgeInsets.all(12 * scale),
                        decoration: BoxDecoration(color: const Color(0xFFF3F3F3), borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            statusRow('Basic Profile Info', 'Verified', true),
                            SizedBox(height: 10 * scale),
                            statusRow('Uploaded Documents', 'Needs Update', false),
                          ],
                        ),
                      ),
                      SizedBox(height: 10 * scale),
                      HireUsButton(
                        text: 'Edit & Resubmit',
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const EditAndResubmitScreen()));
                        },
                      ),
                      SizedBox(height: 12 * scale),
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
