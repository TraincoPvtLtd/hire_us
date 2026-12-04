
import 'package:flutter/material.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() =>
      _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {

  String selectedType = 'Skilled Worker';

  // Selectable role card
  Widget roleCard(String title, String description) {
    bool isSelected = selectedType == title;

    return InkWell(
      onTap: () {
        setState(() {
          selectedType = title;
        });
      },
      child: Container(
        width: double.infinity,
        height: 89,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryDark
              : Colors.white,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                color: isSelected
                    ? Colors.white
                    : Colors.black,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: isSelected
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ],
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
          const SizedBox(height: 28),

          // Hire Us logo
          const HireUsLogo(width: 105),

          const Spacer(),

          // Original animation
          Center(
            child: Lottie.asset(
              'assets/animations/choose type.json',
              height: 205,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 10),

          // Title
          const Center(
            child: Text(
              'Join HireUs',
              style: TextStyle(
                fontSize: 29,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 5),

          // Subtitle
          const Center(
            child: Text(
              'Choose how you want to use the app',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ),

          const SizedBox(height: 17),

          // Blue selection area
          Center(
            child: Container(
              width: 251,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFA8C6E6),
                border: Border.all(
                  color: const Color(0xFF27354E),
                ),
                borderRadius: BorderRadius.circular(23),
              ),

              child: Column(
                children: [
                  // Skilled Worker
                  roleCard(
                    'Skilled Worker',
                    'Individual Provider or Contract\nlooking for jobs',
                  ),

                  const SizedBox(height: 18),

                  // Residential Client
                  roleCard(
                    'Residential Client',
                    'Hire skilled workers or post gigs',
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          const PoweredByText(fontSize: 13),

          const SizedBox(height: 22),
        ],
      ),
    );
  }
}
