import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/Individual_document_upload_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

class ChooseSkillsScreen extends StatefulWidget {
  final Set<String> initialSelectedSkills;
  final ValueChanged<Set<String>>? onNext;

  const ChooseSkillsScreen({
    super.key,
    this.initialSelectedSkills = const {},
    this.onNext,
  });

  @override
  State<ChooseSkillsScreen> createState() => _ChooseSkillsScreenState();
}

class _ChooseSkillsScreenState extends State<ChooseSkillsScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final Set<String> _selectedSkills = Set<String>.from(
    widget.initialSelectedSkills,
  );

  String _searchQuery = '';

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

  void _toggleSkill(String skill, {String? parent}) {
    setState(() {
      if (_selectedSkills.contains(skill)) {
        _selectedSkills.remove(skill);
      } else {
        _selectedSkills.add(skill);
        if (parent != null) {
          _selectedSkills.add(parent);
        }
      }
    });
  }

  bool _matchesSearch(String value) {
    final trimmed = _searchQuery.trim().toLowerCase();
    if (trimmed.isEmpty) return true;
    return value.toLowerCase().contains(trimmed);
  }

  void _handleNext() {
    FocusScope.of(context).unfocus();
    if (_selectedSkills.isEmpty) {
      AppAlert.warning(context, 'Please select at least one skill.');
      return;
    }
    if (widget.onNext != null) {
      widget.onNext!(Set<String>.unmodifiable(_selectedSkills));



      return;
    }
    AppAlert.success(
      context,
      'Selected ${_selectedSkills.length} skill(s).',
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const UploadDocumentsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasQuery = _searchQuery.trim().isNotEmpty;
    final hasMatches = _categories.entries.any((category) {
      return category.value.entries.any((entry) {
        return _matchesSearch(category.key) ||
            _matchesSearch(entry.key) ||
            entry.value.any(_matchesSearch);
      });
    });

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const HireUsLogo(width: 108),
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                        'Choose your skills',
                        style: GoogleFonts.josefinSans(
                          fontSize: 29,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSearchField(hasQuery),
                    const SizedBox(height: 16),
                    Expanded(
                      child: hasMatches
                          ? SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ..._categories.entries.map(
                                  (category) => _buildCategory(
                                category.key,
                                category.value,
                                hasQuery,
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      )
                          : Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.search_off_rounded,
                                size: 40,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'No matching skills found',
                                style: GoogleFonts.josefinSans(
                                  fontSize: 15,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomSection(),
      ),
    );
  }

  Widget _buildSearchField(bool hasQuery) {
    return TextField(
      controller: _searchController,
      textInputAction: TextInputAction.search,
      onChanged: (value) {
        setState(() => _searchQuery = value);
      },
      style: GoogleFonts.josefinSans(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: 'Search Skills',
        hintStyle: GoogleFonts.josefinSans(
          fontSize: 13.5,
          color: AppColors.textSecondary,
        ),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: AppColors.textSecondary,
          size: 21,
        ),
        suffixIcon: hasQuery
            ? IconButton(
          tooltip: 'Clear search',
          onPressed: () {
            _searchController.clear();
            setState(() => _searchQuery = '');
          },
          icon: const Icon(
            Icons.close_rounded,
            color: AppColors.textSecondary,
            size: 19,
          ),
        )
            : null,
        filled: true,
        fillColor: AppColors.surface,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
        ),
      ),
    );
  }

  Widget _buildCategory(
      String title,
      Map<String, List<String>> skills,
      bool hasQuery,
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

      final showSubSkills = entry.value.isNotEmpty &&
          (_selectedSkills.contains(entry.key) || hasQuery);

      if (showSubSkills) {
        skillWidgets.add(
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: List<Widget>.from(currentRow),
          ),
        );
        currentRow = [];
        skillWidgets.add(const SizedBox(height: 12));
        final filteredChildren = entry.value.where((skill) {
          return !hasQuery ||
              _matchesSearch(skill) ||
              _matchesSearch(entry.key) ||
              _matchesSearch(title);
        }).toList();
        skillWidgets.add(
          _buildSubSkills(filteredChildren, parent: entry.key),
        );
        skillWidgets.add(const SizedBox(height: 12));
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
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          ...skillWidgets,
        ],
      ),
    );
  }

  Widget _buildSkillChip(
      String skill, {
        bool isParent = false,
        String? parent,
        List<String> children = const [],
      }) {
    final bool isSelected = _selectedSkills.contains(skill);

    return Material(
      color: isSelected ? AppColors.primary : AppColors.background,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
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
            _toggleSkill(skill, parent: parent);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            skill,
            style: GoogleFonts.josefinSans(
              fontSize: 12.5,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: isSelected ? AppColors.surface : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubSkills(List<String> skills, {required String parent}) {
    if (skills.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        children: skills
            .map((skill) => _buildSkillChip(skill, parent: parent))
            .toList(),
      ),
    );
  }

  Widget _buildBottomSection() {
    return SafeArea(
      top: false,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                HireUsButton(text: 'Next', onPressed: _handleNext),
                const SizedBox(height: 12),
                const PoweredByText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}