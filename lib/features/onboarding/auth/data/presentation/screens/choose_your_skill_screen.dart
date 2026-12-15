
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChooseSkillsScreen extends StatefulWidget {
  const ChooseSkillsScreen({super.key});

  @override
  State<ChooseSkillsScreen> createState() =>
      _ChooseSkillsScreenState();
}

class _ChooseSkillsScreenState
    extends State<ChooseSkillsScreen> {
  final Color _primaryColor = const Color(0xFF2D69AE);

  final TextEditingController _searchController =
  TextEditingController();

  String _searchQuery = '';

  final Set<String> _selectedSkills = {
    'Electrician',
    'House Wiring',
    'Generator & Inverter Setup',
    'Auto Electrician',
    'Alternator & Starter Motor Repair',
    'Battery Jumpstart & Replacement',
  };

  final Map<String, Map<String, List<String>>> _categories = {
    'Construction and Maintenance': {
      'Electrician': [
        'House Wiring',
        'Water Heater / Geyser Installation',
        'Generator & Inverter Setup',
      ],
      'Mason': [],
      'Carpenter': [],
      'HVAC / A/C Technician': [],
    },
    'Automotive & Vehicle Services': {
      'Auto Mechanic': [],
      'Auto Electrician': [
        'Alternator & Starter Motor Repair',
        'Battery Jumpstart & Replacement',
      ],
      'Auto Painting': [],
    },
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSkill(String skill) {
    setState(() {
      if (_selectedSkills.contains(skill)) {
        _selectedSkills.remove(skill);
      } else {
        _selectedSkills.add(skill);
      }
    });
  }

  bool _matchesSearch(String value) {
    return value.toLowerCase().contains(
      _searchQuery.toLowerCase(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 28),

              Image.asset(
                'assets/images/hire_us_logo.png',
                width: 108,
                height: 42,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 12),

              Center(
                child: Text(
                  'Choose your skills',
                  style: GoogleFonts.josefinSans(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              _buildSearchField(),

              const SizedBox(height: 16),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      ..._categories.entries.map(
                            (category) => _buildCategory(
                          category.key,
                          category.value,
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomSection(),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        style: GoogleFonts.roboto(
          fontSize: 13,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          hintText: 'Search Skills',
          hintStyle: GoogleFonts.roboto(
            fontSize: 13,
            color: Colors.black,
          ),
          suffixIcon: const Icon(
            Icons.search_rounded,
            color: Colors.black,
            size: 22,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 12,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildCategory(
      String title,
      Map<String, List<String>> skills,
      ) {
    final visibleSkills = skills.entries.where((entry) {
      return _matchesSearch(title) ||
          _matchesSearch(entry.key) ||
          entry.value.any(_matchesSearch);
    }).toList();

    if (visibleSkills.isEmpty) {
      return const SizedBox.shrink();
    }

    final List<Widget> skillWidgets = [];
    List<Widget> currentRow = [];

    for (final entry in visibleSkills) {
      currentRow.add(
        _buildSkillChip(
          entry.key,
          isParent: true,
          children: entry.value,
        ),
      );

      final showSubSkills =
          entry.value.isNotEmpty &&
              (_selectedSkills.contains(entry.key) ||
                  _searchQuery.isNotEmpty);

      if (showSubSkills) {
        skillWidgets.add(
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: List<Widget>.from(currentRow),
          ),
        );

        currentRow = [];

        skillWidgets.add(
          const SizedBox(height: 12),
        );

        skillWidgets.add(
          _buildSubSkills(
            entry.value.where((skill) {
              return _searchQuery.isEmpty ||
                  _matchesSearch(skill) ||
                  _matchesSearch(entry.key) ||
                  _matchesSearch(title);
            }).toList(),
          ),
        );

        skillWidgets.add(
          const SizedBox(height: 12),
        );
      }
    }

    if (currentRow.isNotEmpty) {
      skillWidgets.add(
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: currentRow,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.josefinSans(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 15),

          ...skillWidgets,
        ],
      ),
    );
  }

  Widget _buildSkillChip(
      String skill, {
        bool isParent = false,
        List<String> children = const [],
      }) {
    final bool isSelected =
    _selectedSkills.contains(skill);

    return Material(
      color: isSelected
          ? _primaryColor
          : const Color(0xFFECECEC),
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: () {
          if (isParent) {
            setState(() {
              if (isSelected) {
                _selectedSkills.remove(skill);
                _selectedSkills.removeAll(children);
              } else {
                _selectedSkills.add(skill);
              }
            });
          } else {
            _toggleSkill(skill);
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 10,
          ),
          child: Text(
            skill,
            style: GoogleFonts.josefinSans(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isSelected
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubSkills(List<String> skills) {
    if (skills.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        children: skills.map((skill) {
          return _buildSkillChip(skill);
        }).toList(),
      ),
    );
  }

  Widget _buildBottomSection() {
    return SafeArea(
      top: false,
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(
          20,
          8,
          20,
          30,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedSkills.isEmpty) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please select at least one skill',
                        ),
                      ),
                    );
                    return;
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: Text(
                  'Next',
                  style: GoogleFonts.roboto(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              'Powered by Trainco (PVT) LTD',
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
