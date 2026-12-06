import 'package:flutter/material.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';
import 'Contact_Document_upload_screen.dart';
import 'Individual_document_upload_screen.dart';
import 'choose_your_skill_screen.dart';

class WorkerTypeScreen extends StatelessWidget {
  const WorkerTypeScreen({super.key});


  void openChooseYourSkill(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SkillSelectionScreen(),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return OnboardingPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 35),

          const HireUsLogo(width: 105),

          const SizedBox(height: 25),

          const Center(
            child: Text(
              'Select Worker Type',
              style: TextStyle(
                fontSize: 28,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Center(
            child: Text(
              'Choose how you want to register as a provider',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
          ),

          const Spacer(),

          Center(
            child: Container(
              width: 320,
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 30,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF9FBFDF),
                border: Border.all(
                  color: const Color(0xFF27354E),
                ),
                borderRadius: BorderRadius.circular(26),
              ),

              child: Column(
                children: [

                  // Individual Provider
                  GestureDetector(
                    onTap: () => openChooseYourSkill(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primaryDark,
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: Column(
                        children: [
                          Lottie.asset(
                            'assets/animations/Femenine_Color_palette_of_a_painter.json',
                            height: 60,
                            fit: BoxFit.contain,
                          ),

                          const SizedBox(height: 5),

                          const Text(
                            'Individual Provider',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 21,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 6),

                          const Text(
                            'Single worker offering services like '
                                'plumbing, electrical, or welding',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 9),

                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF8C97D2),
                                  borderRadius:
                                  BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'Self Employed',
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 7),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF8C97D2),
                                  borderRadius:
                                  BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'Single Person',
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  // Contractor
                  GestureDetector(
                    onTap: () => openChooseYourSkill(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: Column(
                        children: [
                          Lottie.asset(
                            'assets/animations/Engineering.json',
                            height: 60,
                            fit: BoxFit.contain,
                          ),

                          const SizedBox(height: 5),

                          const Text(
                            'Contractor',
                            style: TextStyle(
                              fontSize: 21,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 6),

                          const Text(
                            'Registered business offering '
                                'services across multiple working areas',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 9),

                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD3D3D3),
                                  borderRadius:
                                  BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'BR Certificate',
                                  style: TextStyle(fontSize: 9),
                                ),
                              ),

                              const SizedBox(width: 7),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD3D3D3),
                                  borderRadius:
                                  BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'Company Logo',
                                  style: TextStyle(fontSize: 9),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          const PoweredByText(),

          const SizedBox(height: 28),
        ],
      ),
    );
  }
}