import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart'
    show FilePicker, FileType, PlatformFile;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/approval_status_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class UploadDocumentsScreen extends StatefulWidget {
  final Future<void> Function(
      XFile nicFront,
      XFile nicBack,
      List<PlatformFile> certificates,
      )? onSubmitted;

  const UploadDocumentsScreen({
    super.key,
    this.onSubmitted,
  });

  @override
  State<UploadDocumentsScreen> createState() => _UploadDocumentsScreenState();
}

class _PickedNicImage {
  final XFile file;
  final Uint8List bytes;

  const _PickedNicImage({
    required this.file,
    required this.bytes,
  });
}

class _PickedDocument {
  final PlatformFile file;
  final int sizeBytes;

  const _PickedDocument({
    required this.file,
    required this.sizeBytes,
  });
}

class _UploadDocumentsScreenState extends State<UploadDocumentsScreen> {
  static const int _maxFileBytes = 5 * 1024 * 1024;
  static const Set<String> _allowedExtensions = {'pdf', 'jpg', 'jpeg', 'png'};

  final ImagePicker _imagePicker = ImagePicker();

  _PickedNicImage? _nicFront;
  _PickedNicImage? _nicBack;
  final List<_PickedDocument> _certificates = [];
  bool _isSubmitting = false;

  String _extensionOf(String fileName) {
    final index = fileName.lastIndexOf('.');
    if (index < 0 || index == fileName.length - 1) return '';
    return fileName.substring(index + 1).toLowerCase();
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

  Future<void> _pickNicImage(bool isFront) async {
    final source = await _chooseImageSource();
    if (source == null || !mounted) return;

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (image == null || !mounted) return;

      final int fileSize = await image.length();
      if (!mounted) return;

      if (fileSize <= 0 || fileSize > _maxFileBytes) {
        AppAlert.warning(context, 'Please select a valid image up to 5MB.');
        return;
      }

      final Uint8List bytes = await image.readAsBytes();
      if (!mounted) return;

      setState(() {
        final picked = _PickedNicImage(file: image, bytes: bytes);
        if (isFront) {
          _nicFront = picked;
        } else {
          _nicBack = picked;
        }
      });
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Unable to select image.');
    }
  }

  Future<void> _pickCertificates() async {
    try {
      final List<PlatformFile> files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: _allowedExtensions.toList(),
      );

      if (files.isEmpty || !mounted) return;

      bool invalidFile = false;
      final List<_PickedDocument> newDocs = [];

      for (final file in files) {
        final ext = _extensionOf(file.name);
        if (!_allowedExtensions.contains(ext)) {
          invalidFile = true;
          continue;
        }

        final int? fileSize = await file.length();
        if (!mounted) return;

        if (fileSize == null || fileSize <= 0 || fileSize > _maxFileBytes) {
          invalidFile = true;
          continue;
        }

        final existsInCurrent = _certificates.any(
              (item) => item.file.name == file.name && item.sizeBytes == fileSize,
        );
        final existsInBatch = newDocs.any(
              (item) => item.file.name == file.name && item.sizeBytes == fileSize,
        );

        if (!existsInCurrent && !existsInBatch) {
          newDocs.add(_PickedDocument(file: file, sizeBytes: fileSize));
        }
      }

      if (newDocs.isNotEmpty) {
        setState(() {
          _certificates.addAll(newDocs);
        });
      }

      if (invalidFile && mounted) {
        AppAlert.warning(
          context,
          'Some files were skipped. Only valid PDF, JPG, or PNG files up to 5MB are allowed.',
        );
      }
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Unable to select certificates.');
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / 1024).toStringAsFixed(0)} KB';
  }

  Future<void> _submitDocuments() async {
    if (_isSubmitting) return;

    if (_nicFront == null || _nicBack == null) {
      AppAlert.warning(context, 'Please upload both sides of your NIC.');
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      if (widget.onSubmitted != null) {
        await widget.onSubmitted!(
          _nicFront!.file,
          _nicBack!.file,
          _certificates.map((doc) => doc.file).toList(),
        );
      } else {
        if (!mounted) return;

        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const ApprovalStatusScreen(),
            ),
        );

        AppAlert.success(context, 'Documents are ready for submission.');
      }
    } catch (_) {
      if (!mounted) return;
      AppAlert.error(context, 'Submission failed. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      bottomNavigationBar: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(top: 8, bottom: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PoweredByText(),
            ],
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: HireUsLogo(width: 108),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Upload Documents',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      fontSize: 29,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 22),
                  _sectionTitle(
                    title: 'National Identity Card (NIC)',
                    label: 'Required',
                    labelColor: AppColors.error,
                  ),
                  const SizedBox(height: 14),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _nicCard(
                            title: 'NIC Front Side',
                            picked: _nicFront,
                            onTap: () => _pickNicImage(true),
                            onRemove: () => setState(() => _nicFront = null),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _nicCard(
                            title: 'NIC Back Side',
                            picked: _nicBack,
                            onTap: () => _pickNicImage(false),
                            onRemove: () => setState(() => _nicBack = null),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _sectionTitle(
                    title: 'Qualification Certificates',
                    label: 'Optional',
                    labelColor: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        _certificateUploadCard(),
                        ..._certificates.asMap().entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: _certificateFileCard(
                              doc: entry.value,
                              index: entry.key,
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _verificationMessage(),
                  const SizedBox(height: 12),
                  HireUsButton(
                    text: _isSubmitting
                        ? 'Submitting...'
                        : 'Submit for Approval',
                    onPressed: _submitDocuments,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle({
    required String title,
    required String label,
    required Color labelColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          constraints: const BoxConstraints(minWidth: 82),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            color: labelColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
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
    required _PickedNicImage? picked,
    required VoidCallback onTap,
    required VoidCallback onRemove,
  }) {
    final bool isUploaded = picked != null;

    return Stack(
      children: [
        CustomPaint(
          foregroundPainter: isUploaded
              ? null
              : _DashedBorderPainter(
            color: AppColors.primary.withValues(alpha: 0.7),
            radius: 18,
          ),
          child: Material(
            color: isUploaded
                ? AppColors.success.withValues(alpha: 0.16)
                : AppColors.primaryLight.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 168),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 14,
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
                          height: 74,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const SizedBox(
                              height: 74,
                              child: Icon(
                                Icons.badge_outlined,
                                size: 46,
                                color: AppColors.primary,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        picked.file.name,
                        textAlign: TextAlign.center,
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
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ] else ...[
                      Lottie.asset(
                        'assets/animations/Camera Pop-Up.json',
                        width: 68,
                        height: 68,
                        fit: BoxFit.contain,
                        animate: true,
                        repeat: true,
                        reverse: true,
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            height: 68,
                            child: Icon(
                              Icons.add_a_photo_outlined,
                              size: 40,
                              color: AppColors.primary,
                            ),
                          );
                        },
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
        ),
        if (isUploaded) ...[
          const Positioned(
            top: 8,
            left: 8,
            child: Icon(
              Icons.check_circle,
              color: AppColors.success,
              size: 19,
            ),
          ),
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
                    size: 15,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _certificateUploadCard() {
    return CustomPaint(
      foregroundPainter: _DashedBorderPainter(
        color: AppColors.primary.withValues(alpha: 0.7),
        radius: 16,
      ),
      child: Material(
        color: AppColors.primaryLight.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _pickCertificates,
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 82),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.cloud_upload_rounded,
                  color: AppColors.primary,
                  size: 40,
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upload Certificates',
                        style: GoogleFonts.josefinSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'PDF, JPG or PNG (Max 5MB)',
                        style: GoogleFonts.josefinSans(
                          fontSize: 11.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _certificateFileCard({
    required _PickedDocument doc,
    required int index,
  }) {
    final bool isPdf = _extensionOf(doc.file.name) == 'pdf';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    isPdf ? Icons.picture_as_pdf_rounded : Icons.image_outlined,
                    color: isPdf ? AppColors.accentDark : AppColors.primary,
                    size: 34,
                  ),
                ),
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doc.file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.josefinSans(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatFileSize(doc.sizeBytes),
                  style: GoogleFonts.josefinSans(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove certificate',
            onPressed: () {
              setState(() {
                _certificates.removeAt(index);
              });
            },
            icon: const Icon(
              Icons.delete_outline_rounded,
              size: 22,
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verificationMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_rounded,
            color: AppColors.primary,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Documents are securely reviewed by HireUs Admin for verification.',
              style: GoogleFonts.josefinSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  const _DashedBorderPainter({
    required this.color,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, ui.Size size) {
    if (size.width <= 1 || size.height <= 1) return;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    final rect = Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1);
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final end = (distance + 4).clamp(0.0, metric.length).toDouble();
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += 7;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}