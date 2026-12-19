import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

class IndividualProviderRegScreen extends StatefulWidget {
  const IndividualProviderRegScreen({super.key});

  @override
  State<IndividualProviderRegScreen> createState() =>
      _IndividualProviderRegScreenState();
}

class _IndividualProviderRegScreenState
    extends State<IndividualProviderRegScreen> {
  String selectedArea = 'Colombo';

  Widget field(
    String hint, {
    TextInputType keyboard = TextInputType.text,
    String? error,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          keyboardType: keyboard,
          style: GoogleFonts.roboto(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.roboto(fontSize: 13, color: Colors.black87),
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 11,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: Color(0xFFF0F0F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              error,
              style: GoogleFonts.roboto(fontSize: 10, color: AppColors.error),
            ),
          ),
      ],
    );
  }

  Widget areaChip(String area) {
    final selected = selectedArea == area;
    return InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: () => setState(() => selectedArea = area),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : const Color(0xFFF0F0F0),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          area,
          style: GoogleFonts.josefinSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth.clamp(0.0, 420.0).toDouble();

              return Center(
                child: SizedBox(
                  width: width,
                  height: constraints.maxHeight,
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              const HireUsLogo(width: 108),
                              const SizedBox(height: 12),
                              Center(
                                child: Text(
                                  'Build your profile',
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              Container(
                                width: double.infinity,
                                height: 145,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8E8E8),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 46,
                                      backgroundColor: const Color(0xFFD9D9D9),
                                      child: IconButton(
                                        onPressed: () {},
                                        icon: const Icon(
                                          Icons.camera_alt_outlined,
                                          color: Colors.black87,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 6,
                                      right: 7,
                                      child: IconButton(
                                        onPressed: () {},
                                        icon: const Icon(
                                          Icons.camera_alt_outlined,
                                          color: Colors.black87,
                                          size: 26,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              field(
                                'Display Name',
                                error: 'Invalid NIC Number',
                              ),
                              const SizedBox(height: 8),
                              field(
                                'NIC Number',
                                error: 'Invalid Mobile Number',
                              ),
                              const SizedBox(height: 8),
                              field(
                                'Mobile Number',
                                keyboard: TextInputType.phone,
                              ),
                              const SizedBox(height: 10),
                              field('Address'),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: field(
                                      'Experience (Years)',
                                      keyboard: TextInputType.number,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(child: field('Qualifications')),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Working Areas',
                                style: GoogleFonts.josefinSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  areaChip('Colombo'),
                                  areaChip('Gampaha'),
                                  areaChip('Kurunegala'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      HireUsButton(text: 'Next', onPressed: () {}),
                      const SizedBox(height: 10),
                      HireUsButton(text: 'Next', onPressed: () {}),
                      const SizedBox(height: 9),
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
