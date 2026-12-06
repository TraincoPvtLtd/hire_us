import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

class CUploadDocumentsScreen extends StatefulWidget {
  const CUploadDocumentsScreen({super.key});

  @override
  State<CUploadDocumentsScreen> createState() =>
      _UploadDocumentsScreenState();
}

class _UploadDocumentsScreenState
    extends State<CUploadDocumentsScreen> {

  final Color primaryColor = const Color(0xFF2E6DB4);

  final ImagePicker picker = ImagePicker();

  File? frontImage;
  File? backImage;

  PlatformFile? businessDocument;
  int documentSize = 0;

  // Select NIC images
  Future<void> pickNIC(bool isFront) async {
    final image = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null && mounted) {
      setState(() {
        if (isFront) {
          frontImage = File(image.path);
        } else {
          backImage = File(image.path);
        }
      });
    }
  }

  // Select business registration document
  // Select business registration document
  Future<void> pickDocument() async {
    try {
      final selectedFile = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (selectedFile == null || !mounted) {
        return;
      }

      final size = await selectedFile.length();

      if (!mounted) {
        return;
      }

      if (size == null) {
        showMessage('Unable to read file size');
        return;
      }

      if (size > 5 * 1024 * 1024) {
        showMessage('Maximum file size is 5 MB');
        return;
      }

      setState(() {
        businessDocument = selectedFile;
        documentSize = size;
      });

    } catch (e) {
      if (mounted) {
        showMessage('Unable to upload document');
      }
    }
  }

  // Format file size
  String formatFileSize(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }

    if (bytes >= 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }

    return '$bytes B';
  }

  // Show messages
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // Submit documents
  void submitDocuments() {
    if (frontImage == null ||
        backImage == null ||
        businessDocument == null) {
      showMessage('Please upload all required documents');
      return;
    }

    showMessage('All documents are ready for submission');
  }

  // Required badge
  Widget requiredBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE83232),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Required',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    );
  }

  // Section heading
  Widget sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        requiredBadge(),
      ],
    );
  }

  // NIC upload card
  Widget nicCard({
    required String title,
    required File? image,
    required bool isFront,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () => pickNIC(isFront),
        child: Container(
          height: 155,
          decoration: BoxDecoration(
            color: image != null
                ? const Color(0xFFA5E7C3)
                : const Color(0xFFCDCEE3),
            borderRadius: BorderRadius.circular(18),
            border: image == null
                ? Border.all(
              color: primaryColor,
              width: 0.7,
            )
                : null,
          ),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (image != null) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.file(
                            image,
                            width: 85,
                            height: 55,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          image.path
                              .split(Platform.pathSeparator)
                              .last,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          'change',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 12,
                          ),
                        ),
                      ] else ...[
                        const Icon(
                          Icons.camera_alt,
                          size: 40,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'Tap to upload',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              if (image != null)
                const Positioned(
                  top: 8,
                  right: 8,
                  child: Icon(
                    Icons.check_circle,
                    color: Color(0xFF19C66A),
                    size: 16,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Business registration upload card
  Widget documentUploadCard() {
    return GestureDetector(
      onTap: pickDocument,
      child: Container(
        height: 80,
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFCDCEE3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: primaryColor,
            width: 0.7,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.cloud_upload,
              color: primaryColor,
              size: 45,
            ),

            const SizedBox(width: 15),

            const Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upload Business Registration (BR)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    'PDF, JPG or PNG (Max 5MB)',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Uploaded document preview
  Widget uploadedDocumentCard() {
    final PlatformFile? file = businessDocument;

    if (file == null) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: primaryColor,
        ),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              Icon(
                file.extension?.toLowerCase() == 'pdf'
                    ? Icons.picture_as_pdf
                    : Icons.image,
                color: Colors.deepOrange,
                size: 38,
              ),

              const SizedBox(width: 18),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      formatFileSize(documentSize),
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {
                  setState(() {
                    businessDocument = null;
                    documentSize = 0;
                  });
                },
                icon: const Icon(
                  Icons.delete_outline,
                  size: 20,
                ),
              ),
            ],
          ),

          const Positioned(
            top: 5,
            right: 0,
            child: Icon(
              Icons.check_circle,
              color: Color(0xFF19C66A),
              size: 14,
            ),
          ),
        ],
      ),
    );
  }

  // Privacy message
  Widget privacyMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFB3CEE7),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          Icon(
            Icons.verified_user,
            color: primaryColor,
            size: 17,
          ),

          const SizedBox(width: 7),

          const Expanded(
            child: Text(
              'BR details remain private and are used only for Admin verification.',
              style: TextStyle(
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 25,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // HireUs logo
              Image.asset(
                'assets/images/hire_us_logo.png',
                width: 95,
                height: 40,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 10),

              // Screen title
              const Center(
                child: Text(
                  'Upload Documents',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // NIC section
              sectionTitle('Owner / Director NIC'),

              const SizedBox(height: 16),

              Row(
                children: [
                  nicCard(
                    title: 'NIC Front Side',
                    image: frontImage,
                    isFront: true,
                  ),

                  const SizedBox(width: 7),

                  nicCard(
                    title: 'NIC Back Side',
                    image: backImage,
                    isFront: false,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Business registration section
              sectionTitle('Business Registration (BR)'),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F6),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    documentUploadCard(),

                    if (businessDocument != null) ...[
                      const SizedBox(height: 8),
                      uploadedDocumentCard(),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 12),

              privacyMessage(),

              const SizedBox(height: 8),

              // Submit button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: submitDocuments,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Text(
                    'Submit for Approval',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Footer
              const Center(
                child: Text(
                  'Powered by Trainco (PVT) LTD',
                  style: TextStyle(
                    color: Color(0xFF626B7B),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}