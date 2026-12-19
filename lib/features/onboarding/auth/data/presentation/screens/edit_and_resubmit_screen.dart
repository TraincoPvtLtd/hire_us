import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

class EditAndResubmitScreen extends StatelessWidget {
  const EditAndResubmitScreen({super.key});

  Widget labelRow(String title, String status, Color color) {
    return Row(
      children: [
        Expanded(child: Text(title, style: GoogleFonts.josefinSans(fontSize: 14, fontWeight: FontWeight.w600))),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
          child: Text(status, style: GoogleFonts.josefinSans(fontSize: 12, color: Colors.white)),
        ),
      ],
    );
  }

  Widget nicCard(String title, {required bool isFront}) {
    return Container(
      decoration: BoxDecoration(
        color: isFront ? const Color(0xFFB6F0C9) : const Color(0xFFD5D7E6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Stack(
          children: [
            if (isFront)
              const Positioned(
                top: 8,
                right: 8,
                child: Icon(Icons.check_circle, color: AppColors.success, size: 18),
              ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Lottie.asset(
                        'assets/animations/Camera Pop-Up.json',
                        width: 64,
                        height: 64,
                        fit: BoxFit.contain,
                        repeat: true,
                        reverse: true,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: GoogleFonts.josefinSans(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Tap to upload',
                        style: GoogleFonts.josefinSans(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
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
                      Center(
                        child: Text('Edit & Resubmit', style: GoogleFonts.josefinSans(fontSize: 32 * scale, color: Colors.black)),
                      ),
                      SizedBox(height: 10 * scale),
                      Center(
                        child: Text('Update the flagged items below and resubmit for review.',
                            textAlign: TextAlign.center, style: GoogleFonts.josefinSans(fontSize: 14 * scale, color: AppColors.textSecondary)),
                      ),
                      SizedBox(height: 14 * scale),
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE8A0A0)),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10 * scale),
                              color: const Color(0xFFFAD7D7),
                              child: labelRow('Rejection Reason', 'Action Required', AppColors.error),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10 * scale),
                              child: Text('NIC back side image is blurry and unreadable.\nPlease upload a clear photo and resubmit.',
                                  style: GoogleFonts.josefinSans(fontSize: 13 * scale)),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12 * scale),
                      labelRow('Basic Profile Info', 'Verified', AppColors.success),
                      SizedBox(height: 8 * scale),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6 * scale),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFB4B4B4)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.account_circle, size: 30, color: Colors.black87),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('HireUs', style: GoogleFonts.josefinSans(fontSize: 15 * scale, fontWeight: FontWeight.w600)),
                                  Text('Colombo', style: GoogleFonts.josefinSans(fontSize: 11 * scale, color: AppColors.textSecondary)),
                                ],
                              ),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                minimumSize: const Size(44, 36),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () {},
                              child: const Text('Edit'),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12 * scale),
                      labelRow('National Identity Card (NIC)', 'Re-upload', AppColors.error),
                      SizedBox(height: 10 * scale),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: nicCard('NIC Front Side', isFront: false)),
                            const SizedBox(width: 8),
                            Expanded(child: nicCard('NIC Back Side', isFront: false)),
                          ],
                        ),
                      ),
                      SizedBox(height: 12 * scale),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5 * scale),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF9E9E9E)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Image.asset('assets/icons/icons8-pdf-48.png', width: 34, height: 34),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('NVQ_LEVEL_4_Cert.pdf', overflow: TextOverflow.ellipsis, style: GoogleFonts.josefinSans(fontSize: 13 * scale)),
                                  Text('1.2 MB', style: GoogleFonts.josefinSans(fontSize: 11 * scale, color: AppColors.textSecondary)),
                                ],
                              ),
                            ),
                            const Icon(Icons.check_circle, color: AppColors.success, size: 18),
                            IconButton(
                              constraints: const BoxConstraints(minWidth: 40, minHeight: 36),
                              padding: EdgeInsets.zero,
                              onPressed: () {},
                              icon: const Icon(Icons.refresh_rounded),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8 * scale),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 9, vertical: 8 * scale),
                        decoration: BoxDecoration(color: const Color(0xFFB6CEE7), borderRadius: BorderRadius.circular(6)),
                        child: Row(
                          children: [
                            Image.asset('assets/icons/icons8-info-48.png', width: 16, height: 16, color: AppColors.primary),
                            const SizedBox(width: 7),
                            Expanded(child: Text('Updated details will be sent directly to HireUs Admin', style: GoogleFonts.josefinSans(fontSize: 11 * scale))),
                          ],
                        ),
                      ),
                      SizedBox(height: 10 * scale),
                      HireUsButton(text: 'Submit for Approval', onPressed: () {}),
                      SizedBox(height: 12 * scale),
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
