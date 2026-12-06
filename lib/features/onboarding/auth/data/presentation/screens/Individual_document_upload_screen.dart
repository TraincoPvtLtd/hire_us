import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';

class UploadDocumentsScreen extends StatefulWidget {
  const UploadDocumentsScreen({super.key});

  @override
  State<UploadDocumentsScreen> createState() =>
      _UploadDocumentsScreenState();
}

class _UploadDocumentsScreenState
    extends State<UploadDocumentsScreen> {

  final Color blue = const Color(0xFF2E6DB4);

  PlatformFile? nicFront;
  PlatformFile? nicBack;

  Uint8List? frontImage;
  Uint8List? backImage;

  List<PlatformFile> certificates = [];
  List<int> certificateSizes = [];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Select NIC Image
  Future<void> pickNIC(bool isFront) async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
      );

      if (file == null) return;

      final size = await file.length();

      if (!mounted) return;

      if (size == null || size > 5 * 1024 * 1024) {
        showMessage('Maximum file size is 5MB');
        return;
      }

      final image = await file.readAsBytes();

      if (!mounted) return;

      setState(() {
        if (isFront) {
          nicFront = file;
          frontImage = image;
        } else {
          nicBack = file;
          backImage = image;
        }
      });
    } catch (e) {
      if (mounted) {
        showMessage('Unable to select image');
      }
    }
  }

  // Select Certificates
  Future<void> pickCertificate() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      for (final file in files) {
        final size = await file.length();

        if (!mounted) return;

        if (size == null || size > 5 * 1024 * 1024) {
          showMessage('Maximum file size is 5MB');
          continue;
        }

        setState(() {
          certificates.add(file);
          certificateSizes.add(size);
        });
      }
    } catch (e) {
      if (mounted) {
        showMessage('Unable to select certificate');
      }
    }
  }

  // Remove Certificate
  void removeCertificate(int index) {
    setState(() {
      certificates.removeAt(index);
      certificateSizes.removeAt(index);
    });
  }

  // Submit Documents
  void submitDocuments() {
    if (nicFront == null || nicBack == null) {
      showMessage('Please upload both sides of your NIC');
      return;
    }

    showMessage('Documents are ready for submission');
  }

  // Required / Optional Label
  Widget statusLabel(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.white,
        ),
      ),
    );
  }

  // NIC Upload Card
  Widget nicCard(bool isFront) {

    PlatformFile? file = isFront ? nicFront : nicBack;

    Uint8List? image = isFront ? frontImage : backImage;

    bool isUploaded = file != null && image != null;

    return Expanded(
      child: GestureDetector(
        onTap: () => pickNIC(isFront),
        child: Container(
          height: 165,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isUploaded
                ? const Color(0xFFA3E6BF)
                : const Color(0xFFCACDE1),
            borderRadius: BorderRadius.circular(20),
            border: isUploaded
                ? null
                : Border.all(
              color: blue,
              width: 0.8,
            ),
          ),
          child: Stack(
            children: [

              if (isUploaded)
                const Align(
                  alignment: Alignment.topRight,
                  child: Icon(
                    Icons.check_circle,
                    color: Color(0xFF18BE61),
                    size: 18,
                  ),
                ),

              Center(
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [

                    if (isUploaded)
                      Image.memory(
                        image!,
                        width: 100,
                        height: 65,
                        fit: BoxFit.contain,
                      )
                    else
                      const Icon(
                        Icons.camera_alt_outlined,
                        size: 45,
                        color: Colors.black,
                      ),

                    const SizedBox(height: 10),

                    Text(
                      isUploaded
                          ? file!.name
                          : isFront
                          ? 'NIC Front Side'
                          : 'NIC Back Side',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      isUploaded
                          ? 'change'
                          : 'Tap to upload',
                      style: TextStyle(
                        fontSize: 12,
                        color: isUploaded
                            ? blue
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Uploaded Certificate Card
  Widget certificateCard(int index) {

    PlatformFile file = certificates[index];

    String fileSize =
    (certificateSizes[index] / (1024 * 1024))
        .toStringAsFixed(1);

    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFF4545A0),
          width: 0.8,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [

          Icon(
            file.extension?.toLowerCase() == 'pdf'
                ? Icons.picture_as_pdf
                : Icons.image_outlined,
            color: Colors.deepOrange,
            size: 40,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  '$fileSize MB',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () => removeCertificate(index),
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.black,
              size: 22,
            ),
          ),

          const Icon(
            Icons.check_circle,
            color: Color(0xFF18BE61),
            size: 16,
          ),
        ],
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
              'Upload Documents',
              style: TextStyle(
                fontSize: 28,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  // NIC Title
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'National Identity Card (NIC)',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      statusLabel(
                        'Required',
                        const Color(0xFFE83333),
                      ),
                    ],
                  ),

                  const SizedBox(height: 17),

                  // NIC Cards
                  Row(
                    children: [
                      nicCard(true),

                      const SizedBox(width: 7),

                      nicCard(false),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Certificate Title
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Qualification Certificates',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      statusLabel(
                        'Optional',
                        const Color(0xFF9297A3),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Certificate Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [

                        // Upload Button
                        GestureDetector(
                          onTap: pickCertificate,
                          child: Container(
                            width: double.infinity,
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 22,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD5D8E6),
                              borderRadius:
                              BorderRadius.circular(18),
                              border: Border.all(
                                color: blue,
                                width: 0.8,
                              ),
                            ),
                            child: Row(
                              children: [

                                Icon(
                                  Icons.cloud_upload,
                                  size: 45,
                                  color: blue,
                                ),

                                const SizedBox(width: 20),

                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Upload Certificates',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.black,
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
                        ),

                        // Uploaded Certificates
                        for (int i = 0;
                        i < certificates.length;
                        i++)
                          certificateCard(i),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Information Message
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFADC6E0),
                      borderRadius:
                      BorderRadius.circular(7),
                    ),
                    child: Row(
                      children: [

                        Icon(
                          Icons.info,
                          color: blue,
                          size: 17,
                        ),

                        const SizedBox(width: 10),

                        const Expanded(
                          child: Text(
                            'Documents are securely reviewed by '
                                'HireUs Admin for verification.',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Submit Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: submitDocuments,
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
                'Submit for Approval',
                style: TextStyle(
                  fontSize: 22,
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