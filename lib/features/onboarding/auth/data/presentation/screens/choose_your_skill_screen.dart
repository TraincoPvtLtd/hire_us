import 'package:flutter/material.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

import 'Contact_Document_upload_screen.dart';

class SkillSelectionScreen extends StatefulWidget {
  const SkillSelectionScreen({super.key});



  @override
  State<SkillSelectionScreen> createState() =>
      _SkillSelectionScreenState();
}

class _SkillSelectionScreenState
    extends State<SkillSelectionScreen> {
  void openContactUplopadDocuments(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CUploadDocumentsScreen(),
      ),
    );
  }


  final Color blue = const Color(0xFF2E6DB4);

  String searchText = '';

  List<String> selectedSkills = [
    'Electrician',
    'House Wiring',
    'Generator & Inverter Setup',
    'Auto Electrician',
    'Alternator & Starter Motor Repair',
    'Battery Jumpstart & Replacement',
  ];

  void selectSkill(String skill) {
    setState(() {
      if (selectedSkills.contains(skill)) {
        selectedSkills.remove(skill);
      } else {
        selectedSkills.add(skill);
      }
    });
  }

  bool matchesSearch(String skill) {
    return skill.toLowerCase().contains(
      searchText.toLowerCase(),
    );
  }

  Widget skillButton(String skill) {
    bool isSelected = selectedSkills.contains(skill);

    if (!matchesSearch(skill)) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: () => selectSkill(skill),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? blue
              : const Color(0xFFECECEC),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          skill,
          style: TextStyle(
            fontSize: 12,
            color: isSelected
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget subSkills(List<String> skills) {
    if (!skills.any(matchesSearch)) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 7,
        children: skills
            .where(matchesSearch)
            .map((skill) => skillButton(skill))
            .toList(),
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

          const SizedBox(height: 15),

          const Center(
            child: Text(
              'Choose your skills',
              style: TextStyle(
                fontSize: 30,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 23),

          // Search Bar
          TextField(
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Search Skills',
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
              suffixIcon: const Icon(
                Icons.search,
                color: Colors.black,
              ),
              contentPadding:
              const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: blue,
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  // Construction and Maintenance
                  const Text(
                    'Construction and Maintenance',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      skillButton('Electrician'),
                      skillButton('Mason'),
                      skillButton('Carpenter'),
                    ],
                  ),

                  const SizedBox(height: 13),

                  if (selectedSkills.contains(
                    'Electrician',
                  ) ||
                      searchText.isNotEmpty)
                    subSkills([
                      'House Wiring',
                      'Water Heater / Geyser Installation',
                      'Generator & Inverter Setup',
                    ]),

                  const SizedBox(height: 15),

                  skillButton(
                    'HVAC / A/C Technician',
                  ),

                  const SizedBox(height: 22),

                  // Automotive and Vehicle Services
                  const Text(
                    'Automotive & Vehicle Services',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      skillButton('Auto Mechanic'),
                      skillButton('Auto Electrician'),
                      skillButton('Auto Painting'),
                    ],
                  ),

                  const SizedBox(height: 13),

                  if (selectedSkills.contains(
                    'Auto Electrician',
                  ) ||
                      searchText.isNotEmpty)
                    subSkills([
                      'Alternator & Starter Motor Repair',
                      'Battery Jumpstart & Replacement',
                    ]),

                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Next Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                if (selectedSkills.isEmpty) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Please select your skills',
                      ),
                    ),
                  );
                  return;
                }

                openContactUplopadDocuments(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Next',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          const PoweredByText(),

          const SizedBox(height: 28),
        ],
      ),
    );
  }
}