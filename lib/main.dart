import 'package:flutter/material.dart';
import 'package:flutter_application/services/auth_service.dart';

import 'pages/home_page.dart';
import 'pages/welcome_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final currentUser = await AuthService.getCurrentUser();
  runApp(SkillSwapApp(isLoggedIn: currentUser != null));
}

class SkillSwapApp extends StatelessWidget {
  final bool isLoggedIn;

  const SkillSwapApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SkillSwap',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6554F0)),
      ),
      home: isLoggedIn ? const HomePage() : const WelcomePage(),
    );
  }
}