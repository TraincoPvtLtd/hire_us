import 'package:flutter/material.dart';
import 'package:hire_us/core/theme/app_theme.dart';
import 'package:hire_us/features/onboarding/presentation/screens/welcome_screen.dart';

import 'features/onboarding/auth/data/presentation/screens/Contact_Document_upload_screen.dart';
import 'features/onboarding/auth/data/presentation/screens/Individual_document_upload_screen.dart';
import 'features/onboarding/auth/data/presentation/screens/choose_your_skill_screen.dart';
import 'features/onboarding/auth/data/presentation/screens/worker_type_selection_screen.dart';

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
<<<<<<< Updated upstream
      theme: AppTheme.LightTheme,
      home: const WelcomeScreen(),
=======
      theme: AppTheme.lightTheme,
      home: const WorkerTypeScreen(),
>>>>>>> Stashed changes
    );
  }

}