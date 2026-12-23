import 'dart:typed_data';

import 'package:file_picker/file_picker.dart'
    show FilePicker, FileType, PlatformFile;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class EditAndResubmitScreen extends StatefulWidget {
  final String rejectionReason;
  final String profileName;
  final String profileLocation;
  final bool profileVerified;
  final bool nicFrontVerified;
  final bool nicBackVerified;
  final String existingCertificateName;
  final String existingCertificateSize;
  final VoidCallback? onEditProfile;
  final Future<void> Function(
      XFile? newNicFront,
      XFile? newNicBack,
      PlatformFile? newCertificate,
      )? onResubmit;

  const EditAndResubmitScreen({
    super.key,
    this.rejectionReason =
    'NIC back side image is blurry and unreadable.\nPlease upload a clear photo and resubmit.',
    this.profileName = 'HireUs',
    this.profileLocation = 'Colombo',
    this.profileVerified = true,
    this.nicFrontVerified = true,
    this.nicBackVerified = false,
    this.existingCertificateName = 'NVQ_LEVEL_4_Cert.pdf',
    this.existingCertificateSize = '1.2 MB',
    this.onEditProfile,
    this.onResubmit,
  });

  @override
  State<EditAndResubmitScreen> createState() => _EditAndResubmitScreenState();
}

class _PickedNic {
  final XFile file;
  final Uint8List bytes;

  const _PickedNic({
    required this.file,
    required this.bytes,
  });
}

class _EditAndResubmitScreenState extends State<EditAndResubmitScreen> {
  static const int _maxFileBytes = 5 * 1024 * 1024;
  static const Set<String> _allowedExtensions = {'pdf', 'jpg', 'jpeg', 'png'};

  final ImagePicker _imagePicker = ImagePicker();

  _PickedNic? _newNicFront;
  _PickedNic? _newNicBack;

  PlatformFile? _newCertificate;
  int? _newCertificateSize;
  bool _isSubmitting = false;

  String _extensionOf(String fileName) {
    final index = fileName.lastIndexOf('.');
    if (index < 0 || index == fileName.length - 1) return '';
    return fileName.substring(index + 1).toLowerCase();
  }

  String _formatFileSize(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / 1024).toStringAsFixed(0)} KB';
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

  Future<void> _pickNic(bool isFront) async {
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

      if (size <= 0 || size > _maxFileBytes) {
        AppAlert.warning(context, 'Please select a valid image up to 5MB.');
        return;
      }

      final bytes = await image.readAsBytes();
      if (!mounted) return;

      setState(() {
        final picked = _PickedNic(file: image, bytes: bytes);
        if (isFront) {
          _newNicFront = picked;
        } else {
          _newNicBack = picked;
        }
      });
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Unable to select image.');
    }
  }

  Future<void> _replaceCertificate() async {
    try {
      final PlatformFile? file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: _allowedExtensions.toList(),
      );
      if (file == null || !mounted) return;

      final ext = _extensionOf(file.name);
      if (!_allowedExtensions.contains(ext)) {
        AppAlert.warning(context, 'Only PDF, JPG, JPEG, or PNG files allowed.');
        return;
      }

      final int? fileSize = await file.length();
      if (!mounted) return;

      if (fileSize == null || fileSize <= 0 || fileSize > _maxFileBytes) {
        AppAlert.warning(context, 'Please select a valid file up to 5MB.');
        return;
      }

      setState(() {
        _newCertificate = file;
        _newCertificateSize = fileSize;
      });
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Unable to select certificate.');
    }
  }

  Future<void> _handleResubmit() async {
    if (_isSubmitting) return;

    if (!widget.nicFrontVerified && _newNicFront == null) {
      AppAlert.warning(context, 'Please re-upload the NIC front side.');
      return;
    }

    if (!widget.nicBackVerified && _newNicBack == null) {
      AppAlert.warning(context, 'Please re-upload the NIC back side.');
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      if (widget.onResubmit != null) {
        await widget.onResubmit!(
          _newNicFront?.file,
          _newNicBack?.file,
          _newCertificate,
        );
      } else {
        if (!mounted) return;
        AppAlert.success(
          context,
          'Updated details are ready to send for Admin review.',
        );
      }
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Failed to resubmit. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Widget _labelRow(String title, String status, Color color) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.josefinSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: GoogleFonts.josefinSans(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppColors.surface,
            ),
          ),
        ),
      ],
    );
  }

  Widget _nicCard({
    required String title,
    required bool isVerified,
    required _PickedNic? picked,
    required VoidCallback onTap,
    required VoidCallback onRemove,
  }) {
    final bool hasGreenState = picked != null || isVerified;

    return Stack(
      children: [
        Material(
          color: hasGreenState
              ? AppColors.success.withValues(alpha: 0.16)
              : AppColors.primaryLight.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 158),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: hasGreenState
                      ? AppColors.success.withValues(alpha: 0.45)
                      : AppColors.primary.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (picked != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(
                        picked.bytes,
                        width: double.infinity,
                        height: 68,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            height: 68,
                            child: Icon(
                              Icons.badge_outlined,
                              size: 42,
                              color: AppColors.primary,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      picked.file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.josefinSans(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to change',
                      style: GoogleFonts.josefinSans(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ] else if (isVerified) ...[
                    const Icon(
                      Icons.verified_outlined,
                      size: 46,
                      color: AppColors.success,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Verified • Tap to replace',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ] else ...[
                    Lottie.asset(
                      'assets/animations/Camera Pop-Up.json',
                      width: 62,
                      height: 62,
                      fit: BoxFit.contain,
                      repeat: true,
                      reverse: true,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 62,
                          child: Icon(
                            Icons.add_a_photo_outlined,
                            size: 38,
                            color: AppColors.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to upload',
                      style: GoogleFonts.josefinSans(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (hasGreenState)
          const Positioned(
            top: 8,
            left: 8,
            child: Icon(
              Icons.check_circle,
              color: AppColors.success,
              size: 18,
            ),
          ),
        if (picked != null)
          Positioned(
            top: 4,
            right: 4,
            child: Material(
              color: AppColors.surface,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onRemove,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.close_rounded,
                    size: 14,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final nicAllVerified = (widget.nicFrontVerified || _newNicFront != null) &&
        (widget.nicBackVerified || _newNicBack != null);

    final certName = _newCertificate?.name ?? widget.existingCertificateName;
    final certSize = _newCertificateSize != null
        ? _formatFileSize(_newCertificateSize!)
        : widget.existingCertificateSize;
    final isPdf = _extensionOf(certName) == 'pdf';

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: HireUsLogo(width: 108),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Edit & Resubmit',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 29,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Update the flagged items below and resubmit for review.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.error.withValues(alpha: 0.45),
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          color: AppColors.error.withValues(alpha: 0.14),
                          child: _labelRow(
                            'Rejection Reason',
                            'Action Required',
                            AppColors.error,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            widget.rejectionReason,
                            style: GoogleFonts.josefinSans(
                              fontSize: 13.5,
                              color: AppColors.textPrimary,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _labelRow(
                    'Basic Profile Info',
                    widget.profileVerified ? 'Verified' : 'Needs Update',
                    widget.profileVerified
                        ? AppColors.success
                        : AppColors.error,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.account_circle,
                          size: 32,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.profileName,
                                style: GoogleFonts.josefinSans(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                widget.profileLocation,
                                style: GoogleFonts.josefinSans(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            if (widget.onEditProfile != null) {
                              widget.onEditProfile!();
                            } else {
                              AppAlert.info(
                                context,
                                'Profile editor is not connected yet.',
                              );
                            }
                          },
                          child: Text(
                            'Edit',
                            style: GoogleFonts.josefinSans(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _labelRow(
                    'National Identity Card (NIC)',
                    nicAllVerified ? 'Ready' : 'Re-upload',
                    nicAllVerified ? AppColors.success : AppColors.error,
                  ),
                  const SizedBox(height: 10),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _nicCard(
                            title: 'NIC Front Side',
                            isVerified: widget.nicFrontVerified,
                            picked: _newNicFront,
                            onTap: () => _pickNic(true),
                            onRemove: () => setState(() => _newNicFront = null),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _nicCard(
                            title: 'NIC Back Side',
                            isVerified: widget.nicBackVerified,
                            picked: _newNicBack,
                            onTap: () => _pickNic(false),
                            onRemove: () => setState(() => _newNicBack = null),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        if (isPdf)
                          Image.asset(
                            'assets/icons/icons8-pdf-48.png',
                            width: 34,
                            height: 34,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.picture_as_pdf_rounded,
                                size: 32,
                                color: AppColors.accentDark,
                              );
                            },
                          )
                        else
                          const Icon(
                            Icons.image_outlined,
                            size: 32,
                            color: AppColors.primary,
                          ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                certName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.josefinSans(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                certSize,
                                style: GoogleFonts.josefinSans(
                                  fontSize: 11.5,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.success,
                          size: 18,
                        ),
                        IconButton(
                          tooltip: 'Replace certificate',
                          onPressed: _replaceCertificate,
                          icon: const Icon(
                            Icons.refresh_rounded,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/icons/icons8-info-48.png',
                          width: 18,
                          height: 18,
                          color: AppColors.primary,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.info_outline_rounded,
                              size: 18,
                              color: AppColors.primary,
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Updated details will be sent directly to HireUs Admin.',
                            style: GoogleFonts.josefinSans(
                              fontSize: 11.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  HireUsButton(
                    text: _isSubmitting
                        ? 'Submitting...'
                        : 'Submit for Approval',
                    onPressed: _handleResubmit,
                  ),
                  const SizedBox(height: 12),
                  const PoweredByText(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}