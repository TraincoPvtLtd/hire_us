import 'package:flutter/material.dart';
import 'package:hire_us/core/theme/app_theme.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/worker_type_selection_screen.dart';
import 'package:hire_us/features/onboarding/presentation/screens/welcome_screen.dart';

import 'features/onboarding/auth/data/presentation/screens/contact_upload_document_screen.dart';
import 'features/onboarding/auth/data/presentation/screens/indvidual_document_upload_screen.dart';
import 'features/onboarding/auth/data/presentation/screens/otp_verification_screen.dart';

void main(){
  runApp(const HireUsApp());
}

class HireUsApp extends StatelessWidget{

  const HireUsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HireUs',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const ContractorDocumentUploadScreen(),
    );
  }

}