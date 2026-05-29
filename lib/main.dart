import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';
import 'package:talkify_flutter_app/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase — this reads google-services.json on Android
  // and GoogleService-Info.plist on iOS.
  await Firebase.initializeApp();

  runApp(const TalkifyApp());
}

class TalkifyApp extends StatelessWidget {
  const TalkifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Talkify',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
