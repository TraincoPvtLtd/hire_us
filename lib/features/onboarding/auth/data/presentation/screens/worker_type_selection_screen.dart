
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class WorkerTypeScreen extends StatelessWidget {
  const WorkerTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 420,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 38),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Image.asset(
                              'assets/images/hire_us_logo.png',
                              width: 108,
                              height: 42,
                              fit: BoxFit.contain,


                            ),
                          ),
                          const SizedBox(height: 25),

                          Text(
                            'Select Worker Type',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.josefinSans(
                              fontSize: 31,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            'Choose how you want to register as a provider',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.josefinSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 52),

                          Container(
                            width: 280,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 19,
                              vertical: 25,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF9EBBD8),
                              borderRadius:
                              BorderRadius.circular(28),
                              border: Border.all(
                                color: Colors.black,
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 8),

                                _workerCard(
                                  title: 'Individual Provider',
                                  description:
                                  'Single worker offering services like plumbing, electrical, or welding',
                                  animation:
                                  'assets/animations/Femenine_Color_palette_of_a_painter.json',
                                  tags: [
                                    'NIC Required',
                                    'Single Worker',
                                  ],
                                  backgroundColor:
                                  const Color(0xFF2D3585),
                                  textColor: Colors.white,
                                  tagColor:
                                  const Color(0xFF9299C7),
                                  onTap: () {},
                                ),

                                const SizedBox(height: 44),

                                _workerCard(
                                  title: 'Contractor',
                                  description:
                                  'Registered business offering services across multiple working areas',
                                  animation:
                                  'assets/animations/Engineering.json',
                                  tags: [
                                    'BR Certificate',
                                    'Company Logo',
                                  ],
                                  backgroundColor: Colors.white,
                                  textColor: Colors.black,
                                  tagColor:
                                  const Color(0xFFB5B5B5),
                                  onTap: () {},
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 33),

                          Text(
                            'Powered by Trainco (PVT) LTD',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.roboto(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF6B7280),
                            ),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _workerCard({
    required String title,
    required String description,
    required String animation,
    required List<String> tags,
    required Color backgroundColor,
    required Color textColor,
    required Color tagColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(
            minHeight: 183,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                animation,
                height: 65,
                width: 85,
                fit: BoxFit.contain,
                animate: true,
                repeat: true,
              ),

              const SizedBox(height: 5),

              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.josefinSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 7),

              Text(
                description,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  fontSize: 12,
                  height: 1.35,
                  color: textColor,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 9),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 5,
                children: tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: tagColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.roboto(
                        fontSize: 7,
                        color: textColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
<<<<<<< Updated upstream
}
=======
}
>>>>>>> Stashed changes
