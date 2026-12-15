
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart'
    show FilePicker, FileType, PlatformFile;
import 'package:lottie/lottie.dart';

class UploadDocumentsScreen extends StatefulWidget {
  const UploadDocumentsScreen({super.key});

  @override
  State<UploadDocumentsScreen> createState() =>
      _UploadDocumentsScreenState();
}

class _UploadDocumentsScreenState
    extends State<UploadDocumentsScreen> {
  final Color _primaryColor = const Color(0xFF2D69AE);

  final ImagePicker _imagePicker = ImagePicker();

  XFile? _nicFrontImage;
  XFile? _nicBackImage;

  final List<PlatformFile> _certificates = [];
  final Map<PlatformFile, int> _certificateSizes = {};

  Future<void> _pickNicImage(bool isFront) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null || !mounted) return;

      setState(() {
        if (isFront) {
          _nicFrontImage = image;
        } else {
          _nicBackImage = image;
        }
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to select image'),
        ),
      );
    }
  }

  Future<void> _pickCertificates() async {
    try {
      final List<PlatformFile> files =
      await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'jpg',
          'jpeg',
          'png',
        ],
      );

      if (files.isEmpty || !mounted) return;

      bool invalidFile = false;

      for (final file in files) {
        final int? fileSize = await file.length();

        if (!mounted) return;

        if (fileSize == null ||
            fileSize > 5 * 1024 * 1024) {
          invalidFile = true;
          continue;
        }

        final alreadyExists = _certificates.any(
              (item) =>
          item.name == file.name &&
              _certificateSizes[item] == fileSize,
        );

        if (!alreadyExists) {
          setState(() {
            _certificates.add(file);
            _certificateSizes[file] = fileSize;
          });
        }
      }

      if (invalidFile && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Each certificate must be 5MB or less',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to select certificates'),
        ),
      );
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }

    return '${(bytes / 1024).toStringAsFixed(0)} KB';
  }

  void _submitDocuments() {
    if (_nicFrontImage == null ||
        _nicBackImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please upload both sides of your NIC',
          ),
        ),
      );

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Documents are ready for submission',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(
            top: 12,
            bottom: 30,
          ),
          child: Text(
            'Powered by Trainco (PVT) LTD',
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF6B7280),
            ),
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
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
                        horizontal: 18,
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

                          const SizedBox(height: 12),

                          Text(
                            'Upload Documents',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.josefinSans(
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 22),

                          _sectionTitle(
                            title:
                            'National Identity Card (NIC)',
                            label: 'Required',
                            labelColor:
                            const Color(0xFFE53935),
                          ),

                          const SizedBox(height: 17),

                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _nicCard(
                                  title: 'NIC Front Side',
                                  image: _nicFrontImage,
                                  onTap: () =>
                                      _pickNicImage(true),
                                ),
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: _nicCard(
                                  title: 'NIC Back Side',
                                  image: _nicBackImage,
                                  onTap: () =>
                                      _pickNicImage(false),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          _sectionTitle(
                            title:
                            'Qualification Certificates',
                            label: 'Optional',
                            labelColor:
                            const Color(0xFF949AA5),
                          ),

                          const SizedBox(height: 12),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color:
                              const Color(0xFFF4F4F4),
                              borderRadius:
                              BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                _certificateUploadCard(),

                                ..._certificates
                                    .asMap()
                                    .entries
                                    .map((entry) {
                                  return Padding(
                                    padding:
                                    const EdgeInsets.only(
                                      top: 10,
                                    ),
                                    child: _certificateFileCard(
                                      file: entry.value,
                                      index: entry.key,
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),

                          const SizedBox(height: 14),

                          _verificationMessage(),

                          const SizedBox(height: 7),

                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _submitDocuments,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primaryColor,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(8),
                                ),
                              ),
                              child: Text(
                                'Submit for Approval',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.roboto(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),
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
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),

        const SizedBox(width: 8),

        Container(
          constraints: const BoxConstraints(
            minWidth: 85,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: labelColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.josefinSans(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _nicCard({
    required String title,
    required XFile? image,
    required VoidCallback onTap,
  }) {
    final bool isUploaded = image != null;

    return SizedBox(
      height: 163,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              foregroundPainter: isUploaded
                  ? null
                  : const _DashedBorderPainter(
                color: Color(0xFF656BC5),
                radius: 19,
              ),
              child: Material(
                color: isUploaded
                    ? const Color(0xFFA5E7C0)
                    : const Color(0xFFD5D7E6),
                borderRadius: BorderRadius.circular(19),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 12,
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        if (image != null) ...[
                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(5),
                            child: Image.file(
                              File(image.path),
                              key: ValueKey(image.path),
                              width: 95,
                              height: 65,
                              fit: BoxFit.contain,
                              errorBuilder: (
                                  context,
                                  error,
                                  stackTrace,
                                  ) {
                                return Icon(
                                  Icons.badge_outlined,
                                  size: 55,
                                  color: _primaryColor,
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            image.name,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.josefinSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            'change',
                            style: GoogleFonts.josefinSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: _primaryColor,
                            ),
                          ),
                        ] else ...[
                          Lottie.asset(
                            'assets/animations/Camera Pop-Up.json',
                            width: 75,
                            height: 75,
                            fit: BoxFit.contain,
                            animate: true,
                            repeat: true,
                          ),

<<<<<<< Updated upstream
                          const SizedBox(height: 4),
=======

>>>>>>> Stashed changes

                          const SizedBox(height: 14),

                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.josefinSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            'Tap to upload',
                            style: GoogleFonts.josefinSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color:
                              const Color(0xFF94949C),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          if (isUploaded)
            const Positioned(
              top: 7,
              right: 7,
              child: Icon(
                Icons.check_circle,
                color: Color(0xFF22C55E),
                size: 17,
              ),
            ),
        ],
      ),
    );
  }

  Widget _certificateUploadCard() {
    return SizedBox(
      width: double.infinity,
      height: 82,
      child: CustomPaint(
        foregroundPainter: const _DashedBorderPainter(
          color: Color(0xFF656BC5),
          radius: 16,
        ),
        child: Material(
          color: const Color(0xFFD5D7E6),
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _pickCertificates,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.cloud_upload,
                    color: _primaryColor,
                    size: 45,
                  ),

                  const SizedBox(width: 24),

                  Expanded(
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upload Certificates',
                          style: GoogleFonts.josefinSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          'PDF, JPG or PNG (Max 5MB)',
                          style: GoogleFonts.josefinSans(
                            fontSize: 10,
                            color: const Color(0xFF777780),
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
      ),
    );
  }

  Widget _certificateFileCard({
    required PlatformFile file,
    required int index,
  }) {
    final bool isPdf =
    file.name.toLowerCase().endsWith('.pdf');

    final int fileSize = _certificateSizes[file] ?? 0;

    return Stack(
      children: [
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(
            minHeight: 74,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 19,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F6F6),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: const Color(0xFF656BC5),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                isPdf
                    ? Icons.picture_as_pdf
                    : Icons.image_outlined,
                color: isPdf
                    ? const Color(0xFFFF5722)
                    : _primaryColor,
                size: 39,
              ),

              const SizedBox(width: 17),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.josefinSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      _formatFileSize(fileSize),
                      style: GoogleFonts.josefinSans(
                        fontSize: 10,
                        color: const Color(0xFF777780),
                      ),
                    ),
                  ],
                ),
              ),

              GestureDetector(
                onTap: () {
                  setState(() {
                    _certificateSizes.remove(file);
                    _certificates.removeAt(index);
                  });
                },
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.delete_outline,
                    size: 21,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),

        const Positioned(
          top: 6,
          right: 7,
          child: Icon(
            Icons.check_circle,
            color: Color(0xFF22C55E),
            size: 16,
          ),
        ),
      ],
    );
  }

  Widget _verificationMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFB6D0E8),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info,
            color: _primaryColor,
            size: 16,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              'Documents are securely reviewed by HireUs Admin for verification.',
              style: GoogleFonts.josefinSans(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.black,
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
      ..strokeWidth = 1;

    final rect = Rect.fromLTWH(
      0.5,
      0.5,
      size.width - 1,
      size.height - 1,
    );

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          rect,
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      double distance = 0;

      while (distance < metric.length) {
        final end = (distance + 2)
            .clamp(0.0, metric.length)
            .toDouble();

        canvas.drawPath(
          metric.extractPath(distance, end),
          paint,
        );

        distance += 4;
      }
    }
  }

  @override
  bool shouldRepaint(
      covariant _DashedBorderPainter oldDelegate,
      ) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius;
  }
<<<<<<< Updated upstream
}
=======
}
>>>>>>> Stashed changes
