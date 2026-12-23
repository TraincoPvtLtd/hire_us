import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/choose_your_skill_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:image_picker/image_picker.dart';

class IndividualProviderRegScreen extends StatefulWidget {
  final void Function(Map<String, dynamic>)? onNext;

  const IndividualProviderRegScreen({
    super.key,
    this.onNext,
  });

  @override
  State<IndividualProviderRegScreen> createState() =>
      _IndividualProviderRegScreenState();
}

class _IndividualProviderRegScreenState
    extends State<IndividualProviderRegScreen> {
  static const int _maxImageBytes = 5 * 1024 * 1024;
  static const List<String> _availableAreas = [
    'Colombo',
    'Gampaha',
    'Kurunegala',
  ];

  final _formKey = GlobalKey<FormState>();
  final _imagePicker = ImagePicker();

  final _displayNameController = TextEditingController();
  final _nicController = TextEditingController();
  final _mobileController = TextEditingController();
  final _addressController = TextEditingController();
  final _experienceController = TextEditingController();
  final _qualificationsController = TextEditingController();

  final Set<String> _selectedAreas = {'Colombo'};
  String? _areaError;
  bool _hasSubmitted = false;

  XFile? _avatarFile;
  Uint8List? _avatarBytes;
  XFile? _coverFile;
  Uint8List? _coverBytes;

  @override
  void dispose() {
    _displayNameController.dispose();
    _nicController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _experienceController.dispose();
    _qualificationsController.dispose();
    super.dispose();
  }

  Future<ImageSource?> _chooseImageSource() {
    return showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    'Take a photo',
                    style: GoogleFonts.josefinSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.photo_library_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    'Choose from gallery',
                    style: GoogleFonts.josefinSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickMedia({required bool isAvatar}) async {
    final source = await _chooseImageSource();
    if (source == null || !mounted) return;

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );
      if (image == null || !mounted) return;

      final size = await image.length();
      if (!mounted) return;

      if (size <= 0 || size > _maxImageBytes) {
        AppAlert.warning(context, 'Please select a valid image up to 5MB.');
        return;
      }

      final bytes = await image.readAsBytes();
      if (!mounted) return;

      setState(() {
        if (isAvatar) {
          _avatarFile = image;
          _avatarBytes = bytes;
        } else {
          _coverFile = image;
          _coverBytes = bytes;
        }
      });
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Unable to select image.');
    }
  }

  String? _validateDisplayName(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) {
      return 'Display name is required';
    }
    if (raw.length < 2) {
      return 'Enter at least 2 characters';
    }
    return null;
  }

  String? _validateNic(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) {
      return 'NIC number is required';
    }
    final nicRegex = RegExp(r'^(?:\d{9}[vVxX]|\d{12})$');
    if (!nicRegex.hasMatch(raw)) {
      return 'Enter a valid Sri Lankan NIC';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) {
      return 'Mobile number is required';
    }
    final cleaned = raw.replaceAll(RegExp(r'[\s\-]'), '');
    final slPhoneRegex = RegExp(r'^(?:\+?94|0)[1-9]\d{8}$');
    if (!slPhoneRegex.hasMatch(cleaned)) {
      return 'Enter a valid Sri Lankan number (e.g. 0771234567)';
    }
    return null;
  }

  String? _validateRequired(String? value, String label) {
    if ((value ?? '').trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  String? _validateExperience(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) {
      return 'Required';
    }
    final years = int.tryParse(raw);
    if (years == null || years < 0 || years > 60) {
      return '0–60 only';
    }
    return null;
  }

  void _submitForm() {
    FocusScope.of(context).unfocus();
    setState(() {
      _hasSubmitted = true;
      _areaError =
      _selectedAreas.isEmpty ? 'Select at least one working area' : null;
    });

    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (!isFormValid || _selectedAreas.isEmpty) {
      AppAlert.error(context, 'Please check the highlighted fields.');
      return;
    }

    final payload = <String, dynamic>{
      'displayName': _displayNameController.text.trim(),
      'nic': _nicController.text.trim().toUpperCase(),
      'mobileNumber': _mobileController.text.trim(),
      'address': _addressController.text.trim(),
      'experienceYears': int.parse(_experienceController.text.trim()),
      'qualifications': _qualificationsController.text.trim(),
      'workingAreas': _selectedAreas.toList(),
      'avatarFile': _avatarFile,
      'coverFile': _coverFile,
    };

    if (widget.onNext != null) {
      widget.onNext!(payload);
      return;
    }

    AppAlert.success(
      context,
      'Saved profile for ${_displayNameController.text.trim()}.',
    );

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => const ChooseSkillsScreen()));
  }

  Widget _field({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    TextInputType keyboard = TextInputType.text,
    TextInputAction action = TextInputAction.next,
    TextCapitalization capitalization = TextCapitalization.none,
    List<TextInputFormatter>? inputFormatters,
    IconData? prefixIcon,
  }) {
    final borderRadius = BorderRadius.circular(10);

    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      textInputAction: action,
      textCapitalization: capitalization,
      inputFormatters: inputFormatters,
      validator: validator,
      onFieldSubmitted:
      action == TextInputAction.done ? (_) => _submitForm() : null,
      style: GoogleFonts.josefinSans(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.josefinSans(
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
        errorStyle: GoogleFonts.josefinSans(
          fontSize: 11.5,
          color: AppColors.error,
          height: 1.15,
        ),
        prefixIcon: prefixIcon == null
            ? null
            : Icon(prefixIcon, size: 19, color: AppColors.textSecondary),
        isDense: true,
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: AppColors.error, width: 1.4),
        ),
      ),
    );
  }

  Widget _areaChip(String area) {
    final selected = _selectedAreas.contains(area);

    return Material(
      color: selected ? AppColors.primary : AppColors.background,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          setState(() {
            if (selected) {
              _selectedAreas.remove(area);
            } else {
              _selectedAreas.add(area);
            }
            if (_selectedAreas.isNotEmpty) {
              _areaError = null;
            }
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const Icon(
                  Icons.check_rounded,
                  size: 14,
                  color: AppColors.surface,
                ),
                const SizedBox(width: 5),
              ],
              Text(
                area,
                style: GoogleFonts.josefinSans(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.surface : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMediaHeader() {
    return Container(
      width: double.infinity,
      height: 150,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: _coverBytes != null
                ? Image.memory(
              _coverBytes!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const ColoredBox(color: AppColors.background);
              },
            )
                : const ColoredBox(color: AppColors.background),
          ),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _pickMedia(isAvatar: false),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Container(
            width: 92,
            height: 92,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryLight,
              border: Border.all(color: AppColors.surface, width: 3),
              boxShadow: [
                BoxShadow(
                  color: AppColors.textPrimary.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _pickMedia(isAvatar: true),
                child: _avatarBytes != null
                    ? Image.memory(
                  _avatarBytes!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.primary,
                      size: 26,
                    );
                  },
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.primary,
                      size: 26,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Photo',
                      style: GoogleFonts.josefinSans(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            right: 12,
            child: Material(
              color: AppColors.surface,
              shape: const CircleBorder(),
              elevation: 2,
              shadowColor: AppColors.textPrimary.withValues(alpha: 0.18),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _pickMedia(isAvatar: false),
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(
                    Icons.add_a_photo_outlined,
                    color: AppColors.textPrimary,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      Expanded(
                        child: RepaintBoundary(
                          child: SingleChildScrollView(
                            keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Form(
                              key: _formKey,
                              autovalidateMode: _hasSubmitted
                                  ? AutovalidateMode.onUserInteraction
                                  : AutovalidateMode.disabled,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 8),
                                  const HireUsLogo(width: 108),
                                  const SizedBox(height: 12),
                                  Center(
                                    child: Text(
                                      'Build your profile',
                                      style: GoogleFonts.josefinSans(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  _buildMediaHeader(),
                                  const SizedBox(height: 16),
                                  _field(
                                    controller: _displayNameController,
                                    hint: 'Display Name',
                                    prefixIcon: Icons.person_outline_rounded,
                                    capitalization: TextCapitalization.words,
                                    validator: _validateDisplayName,
                                  ),
                                  const SizedBox(height: 12),
                                  _field(
                                    controller: _nicController,
                                    hint: 'NIC Number',
                                    prefixIcon: Icons.badge_outlined,
                                    capitalization:
                                    TextCapitalization.characters,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(r'[\dvVxX]'),
                                      ),
                                      LengthLimitingTextInputFormatter(12),
                                    ],
                                    validator: _validateNic,
                                  ),
                                  const SizedBox(height: 12),
                                  _field(
                                    controller: _mobileController,
                                    hint: 'Mobile Number (e.g. 0771234567)',
                                    prefixIcon: Icons.phone_outlined,
                                    keyboard: TextInputType.phone,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(r'[\d+\s\-]'),
                                      ),
                                      LengthLimitingTextInputFormatter(15),
                                    ],
                                    validator: _validatePhone,
                                  ),
                                  const SizedBox(height: 12),
                                  _field(
                                    controller: _addressController,
                                    hint: 'Address',
                                    prefixIcon: Icons.location_on_outlined,
                                    capitalization: TextCapitalization.words,
                                    validator: (v) =>
                                        _validateRequired(v, 'Address'),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: _field(
                                          controller: _experienceController,
                                          hint: 'Exp. (Years)',
                                          keyboard: TextInputType.number,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(2),
                                          ],
                                          validator: _validateExperience,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _field(
                                          controller: _qualificationsController,
                                          hint: 'Qualifications',
                                          capitalization:
                                          TextCapitalization.words,
                                          action: TextInputAction.done,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    'Working Areas',
                                    style: GoogleFonts.josefinSans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children:
                                    _availableAreas.map(_areaChip).toList(),
                                  ),
                                  if (_areaError != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Text(
                                        _areaError!,
                                        style: GoogleFonts.josefinSans(
                                          fontSize: 11.5,
                                          color: AppColors.error,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      HireUsButton(text: 'Next', onPressed: _submitForm),
                      const SizedBox(height: 9),
                      const PoweredByText(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}